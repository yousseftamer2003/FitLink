part of 'conversations_cubit.dart';

@freezed
class ConversationsState with _$ConversationsState {
  const factory ConversationsState.initial() = _Initial;
  const factory ConversationsState.loading() = _Loading;
  const factory ConversationsState.failure(String message, {AppMessage? code}) =
      _Failure;
  const factory ConversationsState.success({
    required String currentUserId,
    required List<ConversationEntity> conversations,
  }) = _Success;
}
