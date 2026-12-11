import 'package:bloc/bloc.dart';
import 'package:fitlink_user/core/apis/api_result.dart';
import 'package:fitlink_user/features/auth/domain/repositories/auth_repository.dart';
import 'package:fitlink_user/features/chat/domain/entities/chat_entities.dart';
import 'package:fitlink_user/features/chat/domain/repositories/chat_repository.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:fitlink_user/core/localization/labels.dart';

part 'conversations_state.dart';
part 'conversations_cubit.freezed.dart';

class ConversationsCubit extends Cubit<ConversationsState> {
  ConversationsCubit({
    required ChatRepository chatRepository,
    required AuthRepository authRepository,
  }) : _chatRepository = chatRepository,
       _authRepository = authRepository,
       super(const ConversationsState.initial());

  final ChatRepository _chatRepository;
  final AuthRepository _authRepository;

  Future<void> load() async {
    emit(const ConversationsState.loading());
    final userResult = await _authRepository.getUser();
    final userId = userResult.when(
      success: (user) => user.id,
      failure: (_) => null,
    );
    if (userId == null) {
      emit(
        userResult.when(
          success: (_) => const ConversationsState.failure(
            '',
            code: AppMessage.chatAccount,
          ),
          failure: (error) => ConversationsState.failure(error.message),
        ),
      );
      return;
    }

    final result = await _chatRepository.listConversations();
    result.when(
      success: (conversations) => emit(
        ConversationsState.success(
          currentUserId: userId,
          conversations: conversations,
        ),
      ),
      failure: (error) => emit(ConversationsState.failure(error.message)),
    );
  }

  Future<String?> togglePin(ConversationEntity conversation) async {
    final current = state;
    if (current is! _Success) return null;
    final result = conversation.isPinned
        ? await _chatRepository.unpin(conversation.id)
        : await _chatRepository.pin(conversation.id);
    return result.when(
      success: (pinned) {
        final updated = [
          for (final item in current.conversations)
            if (item.id == conversation.id)
              ConversationEntity(
                id: item.id,
                clientId: item.clientId,
                coachId: item.coachId,
                channel: item.channel,
                unreadCount: item.unreadCount,
                isPinned: pinned,
                lastMessageAt: item.lastMessageAt,
                client: item.client,
                coach: item.coach,
                latestMessage: item.latestMessage,
              )
            else
              item,
        ];
        updated.sort((a, b) {
          if (a.isPinned != b.isPinned) return a.isPinned ? -1 : 1;
          return (b.lastMessageAt ?? '').compareTo(a.lastMessageAt ?? '');
        });
        emit(
          ConversationsState.success(
            currentUserId: current.currentUserId,
            conversations: updated,
          ),
        );
        return null;
      },
      failure: (error) => error.message,
    );
  }
}
