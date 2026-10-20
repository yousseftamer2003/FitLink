class ChatThreadArgs {
  const ChatThreadArgs({
    this.conversationId,
    this.receiverId,
    this.peerName,
  });

  final String? conversationId;
  final String? receiverId;
  final String? peerName;
}
