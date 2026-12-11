part of 'chat_thread_cubit.dart';

@freezed
class ChatThreadState with _$ChatThreadState {
  const factory ChatThreadState.initial() = _Initial;
  const factory ChatThreadState.loading() = _Loading;
  const factory ChatThreadState.failure(String message, {AppMessage? code}) =
      _Failure;
  const factory ChatThreadState.ready({
    required String currentUserId,
    required String peerName,
    required List<ChatMessageEntity> messages,
    ConversationEntity? conversation,
    String? receiverId,
    String? peerPhotoUrl,
    @Default(false) bool sending,
    String? sendError,
    String? liveError,
    @Default(1) int currentPage,
    @Default(1) int lastPage,
    @Default(false) bool loadingOlder,
    AppMessage? sendErrorCode,
  }) = _Ready;
}
