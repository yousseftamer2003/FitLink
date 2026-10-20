import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:fitlink_user/core/constants/app_config.dart';
import 'package:fitlink_user/core/constants/strings.dart';
import 'package:fitlink_user/core/networking/local_token_storage.dart';
import 'package:fitlink_user/features/chat/data/models/chat_models.dart';
import 'package:fitlink_user/features/chat/domain/entities/chat_entities.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

/// Laravel Reverb client using the Pusher protocol.

class ReverbChatClient {
  ReverbChatClient({required TokenProvider tokenProvider})
    : _tokenProvider = tokenProvider;

  final TokenProvider _tokenProvider;

  WebSocketChannel? _socket;
  StreamController<ChatEvent>? _events;
  StreamSubscription<dynamic>? _frames;
  Timer? _reconnectTimer;
  bool _closed = true;
  int _attempt = 0;
  String? _conversationId;
  String? _presenceChannel;

  Stream<ChatEvent> watch({
    required String conversationId,
    required String presenceChannel,
  }) {
    stop();
    _closed = false;
    _attempt = 0;
    _conversationId = conversationId;
    _presenceChannel = presenceChannel;
    _events = StreamController<ChatEvent>.broadcast();
    _connect();
    return _events!.stream;
  }

  void stop() {
    _closed = true;
    _reconnectTimer?.cancel();
    _frames?.cancel();
    _frames = null;
    _socket?.sink.close();
    _socket = null;
    _events?.close();
    _events = null;
  }

  Future<void> _connect() async {
    if (_closed) return;
    final key = AppConfig.reverbAppKey;
    final conversationId = _conversationId;
    final presenceChannel = _presenceChannel;
    final events = _events;
    if (key.isEmpty ||
        conversationId == null ||
        presenceChannel == null ||
        events == null) {
      events?.addError(
        StateError(
          'Live chat needs REVERB_APP_KEY. History and sending still work.',
        ),
      );
      return;
    }

    final origin = Uri.parse(AppConfig.origin);
    final socketUri = Uri(
      scheme: origin.scheme == 'https' ? 'wss' : 'ws',
      host: origin.host,
      port: origin.hasPort ? origin.port : null,
      path: '/app/$key',
      queryParameters: const {
        'protocol': '7',
        'client': 'fitlink',
        'version': '1.0',
        'flash': 'false',
      },
    );

    try {
      final socket = WebSocketChannel.connect(socketUri);
      _socket = socket;
      await socket.ready;
      if (_closed) return;
      _attempt = 0;
      _frames = socket.stream.listen(
        (frame) => _onFrame(frame, conversationId, presenceChannel),
        onError: (_) => _scheduleReconnect(),
        onDone: _scheduleReconnect,
      );
    } catch (_) {
      _scheduleReconnect();
    }
  }

  void _scheduleReconnect() {
    if (_closed) return;
    _frames?.cancel();
    _frames = null;
    _socket?.sink.close();
    _socket = null;
    _attempt += 1;
    final seconds = _attempt.clamp(1, 8);
    _reconnectTimer?.cancel();
    _reconnectTimer = Timer(Duration(seconds: seconds), _connect);
  }

  Future<void> _onFrame(
    dynamic raw,
    String conversationId,
    String presenceChannel,
  ) async {
    final frame = _decode(raw);
    if (frame == null) return;
    final event = frame['event']?.toString() ?? '';
    final data = _decodeData(frame['data']);

    switch (event) {
      case 'pusher:ping':
        _send({'event': 'pusher:pong', 'data': {}});
      case 'pusher:connection_established':
        final socketId = data['socket_id']?.toString();
        if (socketId == null || socketId.isEmpty) {
          _scheduleReconnect();
          return;
        }
        await _subscribe(socketId, presenceChannel);
      case 'pusher:error':
      case 'pusher:subscription_error':
        _events?.addError(
          StateError(data['message']?.toString() ?? 'Chat channel was rejected'),
        );
      case 'message.sent':
        final message = _messageFrom(data, conversationId);
        if (message != null) _events?.add(ChatMessageSent(message));
      case 'messages.seen':
        final readerId = data['reader_id']?.toString();
        final seenConversation = data['conversation_id']?.toString();
        if (readerId != null && readerId.isNotEmpty) {
          _events?.add(
            ChatMessagesSeen(
              conversationId: seenConversation ?? conversationId,
              readerId: readerId,
            ),
          );
        }
    }
  }

  Future<void> _subscribe(String socketId, String presenceChannel) async {
    try {
      final token = await _tokenProvider.getToken();
      if (token == null || token.isEmpty || _closed) return;
      final dio = Dio(
        BaseOptions(
          baseUrl: AppConfig.origin,
          headers: {
            'Accept': 'application/json',
            'Authorization': 'Bearer $token',
          },
          connectTimeout: const Duration(seconds: 20),
          receiveTimeout: const Duration(seconds: 20),
        ),
      );
      final response = await dio.post<Map<String, dynamic>>(
        ApiEndPoints.broadcastingAuth,
        data: {'socket_id': socketId, 'channel_name': presenceChannel},
        options: Options(contentType: Headers.jsonContentType),
      );
      final body = response.data ?? {};
      final auth = body['auth']?.toString();
      if (auth == null || auth.isEmpty || _closed) return;
      _send({
        'event': 'pusher:subscribe',
        'data': {
          'channel': presenceChannel,
          'auth': auth,
          if (body['channel_data'] != null)
            'channel_data': body['channel_data'].toString(),
        },
      });
    } catch (_) {
      _scheduleReconnect();
    }
  }

  void _send(Map<String, dynamic> payload) {
    if (_closed) return;
    _socket?.sink.add(jsonEncode(payload));
  }

  Map<String, dynamic>? _decode(dynamic raw) {
    try {
      final text = raw is String ? raw : raw.toString();
      final decoded = jsonDecode(text);
      if (decoded is Map) return Map<String, dynamic>.from(decoded);
    } catch (_) {}
    return null;
  }

  Map<String, dynamic> _decodeData(dynamic raw) {
    if (raw is Map) return Map<String, dynamic>.from(raw);
    if (raw is String && raw.isNotEmpty) {
      try {
        final decoded = jsonDecode(raw);
        if (decoded is Map) return Map<String, dynamic>.from(decoded);
      } catch (_) {}
    }
    return {};
  }

  ChatMessageEntity? _messageFrom(
    Map<String, dynamic> data,
    String conversationId,
  ) {
    final payload = data['message'] is Map
        ? Map<String, dynamic>.from(data['message'] as Map)
        : data;
    if (payload['id'] == null) return null;
    payload.putIfAbsent('conversation_id', () => conversationId);
    payload.putIfAbsent('sender_id', () => '');
    payload.putIfAbsent('created_at', () => '');
    return ChatMessageModel.fromJson(payload).toEntity();
  }
}
