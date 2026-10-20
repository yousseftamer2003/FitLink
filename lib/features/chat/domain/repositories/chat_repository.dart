import 'package:fitlink_user/core/apis/api_result.dart';
import 'package:fitlink_user/features/chat/domain/entities/chat_entities.dart';

abstract class ChatRepository {
  Future<ApiResult<List<ConversationEntity>>> listConversations();

  Future<ApiResult<ChatMessagePage>> listMessages(
    String conversationId, {
    int page = 1,
  });

  Future<ApiResult<ChatMessageEntity>> sendText({
    String? conversationId,
    String? receiverId,
    required String message,
  });

  Future<ApiResult<ChatMessageEntity>> sendImage({
    String? conversationId,
    String? receiverId,
    required String filePath,
    String? caption,
  });

  Future<ApiResult<void>> markRead(String conversationId);

  Future<ApiResult<bool>> pin(String conversationId);

  Future<ApiResult<bool>> unpin(String conversationId);

  Stream<ChatEvent> watch(ConversationEntity conversation);

  Future<void> stopWatching();
}
