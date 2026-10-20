import 'package:dio/dio.dart';
import 'package:fitlink_user/core/apis/api_error_model.dart';
import 'package:fitlink_user/core/apis/api_result.dart';
import 'package:fitlink_user/core/networking/safe_api_call.dart';
import 'package:fitlink_user/features/chat/data/models/chat_models.dart';
import 'package:fitlink_user/features/chat/data/realtime/reverb_chat_client.dart';
import 'package:fitlink_user/features/chat/data/services/chat_services.dart';
import 'package:fitlink_user/features/chat/domain/entities/chat_entities.dart';
import 'package:fitlink_user/features/chat/domain/repositories/chat_repository.dart';

class ChatRepoImpl implements ChatRepository {
  ChatRepoImpl({
    required ChatServices chatServices,
    required ReverbChatClient reverbChatClient,
  }) : _services = chatServices,
       _realtime = reverbChatClient;

  final ChatServices _services;
  final ReverbChatClient _realtime;

  @override
  Future<ApiResult<List<ConversationEntity>>> listConversations() async {
    final result = await safeApiCall(_services.listConversations);
    return result.when(
      success: (response) => ApiResult.success(
        _maps(response.data['conversations'])
            .map(ConversationModel.fromJson)
            .map((model) => model.toEntity())
            .toList(),
      ),
      failure: ApiResult.failure,
    );
  }

  @override
  Future<ApiResult<ChatMessagePage>> listMessages(
    String conversationId, {
    int page = 1,
  }) async {
    final result = await safeApiCall(
      () => _services.listMessages(conversationId, page),
    );
    return result.when(
      success: (response) {
        final meta = response.data['meta'];
        final metaMap = meta is Map ? Map<String, dynamic>.from(meta) : const {};
        return ApiResult.success(
          ChatMessagePage(
            messages: _maps(response.data['messages'])
                .map(ChatMessageModel.fromJson)
                .map((model) => model.toEntity())
                .toList(),
            currentPage: _asInt(metaMap['current_page'], fallback: page),
            lastPage: _asInt(metaMap['last_page'], fallback: page),
          ),
        );
      },
      failure: ApiResult.failure,
    );
  }

  @override
  Future<ApiResult<ChatMessageEntity>> sendText({
    String? conversationId,
    String? receiverId,
    required String message,
  }) async {
    final result = await safeApiCall(
      () => _services.sendMessage(
        SendChatMessageRequestModel(
          conversationId: conversationId,
          receiverId: receiverId,
          type: 'text',
          message: message,
        ),
      ),
    );
    return result.when(
      success: (response) => _messageFrom(response.data),
      failure: ApiResult.failure,
    );
  }

  @override
  Future<ApiResult<ChatMessageEntity>> sendImage({
    String? conversationId,
    String? receiverId,
    required String filePath,
    String? caption,
  }) async {
    final trimmed = caption?.trim();
    final map = <String, dynamic>{
      'type': 'image',
      'attachment': await MultipartFile.fromFile(filePath),
      'conversation_id': ?conversationId,
      'receiver_id': ?receiverId,
      'message': ?(trimmed == null || trimmed.isEmpty ? null : trimmed),
    };
    final result = await safeApiCall(
      () => _services.sendImage(FormData.fromMap(map)),
    );
    return result.when(
      success: (response) => _messageFrom(response.data),
      failure: ApiResult.failure,
    );
  }

  @override
  Future<ApiResult<void>> markRead(String conversationId) async {
    final result = await safeApiCall(() => _services.markRead(conversationId));
    return result.when(
      success: (_) => const ApiResult.success(null),
      failure: ApiResult.failure,
    );
  }

  @override
  Future<ApiResult<bool>> pin(String conversationId) async {
    final result = await safeApiCall(() => _services.pin(conversationId));
    return result.when(
      success: (response) => ApiResult.success(_pinned(response.data)),
      failure: ApiResult.failure,
    );
  }

  @override
  Future<ApiResult<bool>> unpin(String conversationId) async {
    final result = await safeApiCall(() => _services.unpin(conversationId));
    return result.when(
      success: (response) => ApiResult.success(_pinned(response.data)),
      failure: ApiResult.failure,
    );
  }

  @override
  Stream<ChatEvent> watch(ConversationEntity conversation) {
    return _realtime.watch(
      conversationId: conversation.id,
      presenceChannel: conversation.presenceChannel,
    );
  }

  @override
  Future<void> stopWatching() async {
    _realtime.stop();
  }

  ApiResult<ChatMessageEntity> _messageFrom(Map<String, dynamic> data) {
    final raw = data['message'];
    if (raw is! Map) {
      return ApiResult.failure(
        ApiErrorModel(message: 'Message response was empty'),
      );
    }
    return ApiResult.success(
      ChatMessageModel.fromJson(Map<String, dynamic>.from(raw)).toEntity(),
    );
  }
}

bool _pinned(Map<String, dynamic> data) {
  final raw = data['conversation'];
  if (raw is Map) return raw['is_pinned'] == true;
  return false;
}

List<Map<String, dynamic>> _maps(Object? raw) {
  if (raw is! List) return const [];
  return raw
      .whereType<Map>()
      .map((item) => Map<String, dynamic>.from(item))
      .toList();
}

int _asInt(Object? value, {required int fallback}) {
  if (value is int) return value;
  if (value is num) return value.toInt();
  return int.tryParse(value?.toString() ?? '') ?? fallback;
}
