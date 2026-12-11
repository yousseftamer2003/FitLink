import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:fitlink_user/core/apis/api_result.dart';
import 'package:fitlink_user/features/auth/domain/repositories/auth_repository.dart';
import 'package:fitlink_user/features/chat/domain/entities/chat_entities.dart';
import 'package:fitlink_user/features/chat/domain/repositories/chat_repository.dart';
import 'package:fitlink_user/features/chat/presentation/chat_thread_args.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:fitlink_user/core/localization/labels.dart';

part 'chat_thread_state.dart';
part 'chat_thread_cubit.freezed.dart';

class ChatThreadCubit extends Cubit<ChatThreadState> {
  ChatThreadCubit({
    required ChatRepository chatRepository,
    required AuthRepository authRepository,
  }) : _chatRepository = chatRepository,
       _authRepository = authRepository,
       super(const ChatThreadState.initial());

  final ChatRepository _chatRepository;
  final AuthRepository _authRepository;
  StreamSubscription<ChatEvent>? _events;

  Future<void> open(ChatThreadArgs args) async {
    emit(const ChatThreadState.loading());
    final userResult = await _authRepository.getUser();
    final user = userResult.when(success: (value) => value, failure: (_) => null);
    if (user == null) {
      emit(
        userResult.when(
          success: (_) => const ChatThreadState.failure(
            '',
            code: AppMessage.chatAccount,
          ),
          failure: (error) => ChatThreadState.failure(error.message),
        ),
      );
      return;
    }

    final listed = await _chatRepository.listConversations();
    final conversations = listed.when(
      success: (value) => value,
      failure: (_) => null,
    );
    if (conversations == null) {
      emit(
        listed.when(
          success: (_) => const ChatThreadState.failure(
            '',
            code: AppMessage.chatOpen,
          ),
          failure: (error) => ChatThreadState.failure(error.message),
        ),
      );
      return;
    }

    final match = _match(conversations, args);
    if (match == null) {
      final peerName = args.peerName?.trim();
      emit(
        ChatThreadState.ready(
          currentUserId: user.id,
          peerName: peerName ?? '',
          receiverId: args.receiverId,
          messages: const [],
        ),
      );
      return;
    }

    await _openConversation(match, user.id, args.peerName);
  }

  Future<void> loadOlder() async {
    final ready = _ready;
    final conversation = ready?.conversation;
    if (ready == null ||
        conversation == null ||
        ready.loadingOlder ||
        ready.currentPage >= ready.lastPage) {
      return;
    }

    emit(ready.copyWith(loadingOlder: true, sendError: null));
    final result = await _chatRepository.listMessages(
      conversation.id,
      page: ready.currentPage + 1,
    );
    final current = _ready;
    if (current == null) return;
    result.when(
      success: (page) {
        emit(
          current.copyWith(
            messages: _merge(current.messages, page.messages),
            currentPage: page.currentPage,
            lastPage: page.lastPage,
            loadingOlder: false,
          ),
        );
      },
      failure: (error) => emit(
        current.copyWith(loadingOlder: false, sendError: error.message),
      ),
    );
  }

  Future<void> sendText(String raw) async {
    final text = raw.trim();
    final ready = _ready;
    if (ready == null || ready.sending || text.isEmpty) return;
    if (!_canSend(ready)) return;
    if (text.length > 5000) {
      emit(
        ready.copyWith(
          sendError: null,
          sendErrorCode: AppMessage.chatTooLong,
        ),
      );
      return;
    }
    emit(ready.copyWith(sending: true, sendError: null, sendErrorCode: null));
    final result = await _chatRepository.sendText(
      conversationId: ready.conversation?.id,
      receiverId: ready.conversation == null ? ready.receiverId : null,
      message: text,
    );
    await _applySent(result);
  }

  Future<void> sendImage(String filePath, {String? caption}) async {
    final ready = _ready;
    if (ready == null || ready.sending) return;
    if (!_canSend(ready)) return;
    emit(ready.copyWith(sending: true, sendError: null));
    final result = await _chatRepository.sendImage(
      conversationId: ready.conversation?.id,
      receiverId: ready.conversation == null ? ready.receiverId : null,
      filePath: filePath,
      caption: caption,
    );
    await _applySent(result);
  }

  bool _canSend(_Ready ready) {
    final hasThread = ready.conversation != null ||
        (ready.receiverId != null && ready.receiverId!.isNotEmpty);
    if (hasThread) return true;
    emit(
        ready.copyWith(
          sendError: null,
          sendErrorCode: AppMessage.chatNoSubscription,
        ),
      );
    return false;
  }

  Future<void> _applySent(ApiResult<ChatMessageEntity> result) async {
    final current = _ready;
    if (current == null) return;
    final latest = _ready ?? current;
    await result.when(
      success: (ChatMessageEntity message) async {
        final withMessage = latest.copyWith(
          sending: false,
          messages: _merge([message], latest.messages),
        );
        emit(withMessage);
        if (latest.conversation == null) {
          await _attachConversation(message.conversationId, withMessage);
        }
      },
      failure: (error) async {
        final latest = _ready ?? current;
        emit(latest.copyWith(sending: false, sendError: error.message));
      },
    );
  }

  Future<void> _attachConversation(
    String conversationId,
    ChatThreadState ready,
  ) async {
    if (ready is! _Ready) return;
    final listed = await _chatRepository.listConversations();
    final match = listed.when(
      success: (items) => items.where((item) => item.id == conversationId),
      failure: (_) => const Iterable<ConversationEntity>.empty(),
    );
    final conversation = match.isEmpty ? null : match.first;
    final resolved = conversation ??
        ConversationEntity(
          id: conversationId,
          clientId: '',
          coachId: '',
          channel: 'chat.$conversationId',
          unreadCount: 0,
          isPinned: false,
          client: const ChatParticipantEntity(id: '', fullName: '', role: ''),
          coach: const ChatParticipantEntity(id: '', fullName: '', role: ''),
        );
    final latest = _ready;
    if (latest is! _Ready) return;
    emit(latest.copyWith(conversation: resolved, receiverId: null));
    _listen(resolved);
  }

  Future<void> _openConversation(
    ConversationEntity conversation,
    String currentUserId,
    String? preferredName,
  ) async {
    final peer = conversation.peerOf(currentUserId);
    final page = await _chatRepository.listMessages(conversation.id);
    page.when(
      success: (data) {
        final name = peer.fullName.trim().isNotEmpty
            ? peer.fullName
            : (preferredName ?? '');
        emit(
          ChatThreadState.ready(
            currentUserId: currentUserId,
            peerName: name,
            peerPhotoUrl: peer.profilePhotoUrl,
            conversation: conversation,
            messages: data.messages,
            currentPage: data.currentPage,
            lastPage: data.lastPage,
          ),
        );
        _listen(conversation);
      },
      failure: (error) => emit(ChatThreadState.failure(error.message)),
    );
    await _chatRepository.markRead(conversation.id);
  }

  void _listen(ConversationEntity conversation) {
    _events?.cancel();
    _events = _chatRepository.watch(conversation).listen(
      _onEvent,
      onError: (Object error) {
        final ready = _ready;
        if (ready == null) return;
        emit(ready.copyWith(liveError: error.toString()));
      },
    );
  }

  void _onEvent(ChatEvent event) {
    final ready = _ready;
    if (ready == null) return;
    switch (event) {
      case ChatMessageSent(:final message):
        final conversationId = ready.conversation?.id;
        if (conversationId != null && message.conversationId != conversationId) {
          return;
        }
        emit(ready.copyWith(messages: _merge([message], ready.messages)));
        if (message.senderId != ready.currentUserId && conversationId != null) {
          _chatRepository.markRead(conversationId);
        }
      case ChatMessagesSeen(:final readerId):
        if (readerId == ready.currentUserId) return;
        emit(
          ready.copyWith(
            messages: [
              for (final message in ready.messages)
                message.senderId == ready.currentUserId
                    ? message.copyWith(isRead: true)
                    : message,
            ],
          ),
        );
    }
  }

  ConversationEntity? _match(
    List<ConversationEntity> conversations,
    ChatThreadArgs args,
  ) {
    if (args.conversationId != null) {
      for (final item in conversations) {
        if (item.id == args.conversationId) return item;
      }
    }
    final receiverId = args.receiverId;
    if (receiverId == null) return null;
    for (final item in conversations) {
      if (item.clientId == receiverId || item.coachId == receiverId) return item;
    }
    return null;
  }

  List<ChatMessageEntity> _merge(
    List<ChatMessageEntity> incoming,
    List<ChatMessageEntity> existing,
  ) {
    final seen = <String>{};
    final merged = <ChatMessageEntity>[];
    for (final message in [...incoming, ...existing]) {
      if (message.id.isEmpty || !seen.add(message.id)) continue;
      merged.add(message);
    }
    return merged;
  }

  _Ready? get _ready {
    final current = state;
    if (current is _Ready) return current;
    return null;
  }

  @override
  Future<void> close() {
    _events?.cancel();
    _chatRepository.stopWatching();
    return super.close();
  }
}
