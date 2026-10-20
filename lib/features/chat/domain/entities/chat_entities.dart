enum ChatContentType { text, image }

class ChatParticipantEntity {
  const ChatParticipantEntity({
    required this.id,
    required this.fullName,
    required this.role,
    this.profilePhotoUrl,
  });

  final String id;
  final String fullName;
  final String role;
  final String? profilePhotoUrl;
}

class ChatMessageEntity {
  const ChatMessageEntity({
    required this.id,
    required this.conversationId,
    required this.senderId,
    required this.type,
    required this.isRead,
    required this.createdAt,
    this.message,
    this.attachmentUrl,
    this.sender,
  });

  final String id;
  final String conversationId;
  final String senderId;
  final String? message;
  final ChatContentType type;
  final bool isRead;
  final String? attachmentUrl;
  final String createdAt;
  final ChatParticipantEntity? sender;

  String get preview {
    if (type == ChatContentType.image) {
      final caption = message?.trim();
      if (caption != null && caption.isNotEmpty) return caption;
      return 'Photo';
    }
    return message?.trim().isNotEmpty == true ? message!.trim() : '';
  }

  ChatMessageEntity copyWith({bool? isRead}) {
    return ChatMessageEntity(
      id: id,
      conversationId: conversationId,
      senderId: senderId,
      type: type,
      isRead: isRead ?? this.isRead,
      createdAt: createdAt,
      message: message,
      attachmentUrl: attachmentUrl,
      sender: sender,
    );
  }
}

class ConversationEntity {
  const ConversationEntity({
    required this.id,
    required this.clientId,
    required this.coachId,
    required this.channel,
    required this.unreadCount,
    required this.isPinned,
    required this.client,
    required this.coach,
    this.lastMessageAt,
    this.latestMessage,
  });

  final String id;
  final String clientId;
  final String coachId;
  final String channel;
  final int unreadCount;
  final bool isPinned;
  final String? lastMessageAt;
  final ChatParticipantEntity client;
  final ChatParticipantEntity coach;
  final ChatMessageEntity? latestMessage;

  /// Raw Pusher channel. Echo joins [channel]; the socket subscribes here.
  String get presenceChannel {
    if (channel.startsWith('presence-')) return channel;
    return 'presence-$channel';
  }

  ChatParticipantEntity peerOf(String currentUserId) {
    if (currentUserId == coachId) return client;
    return coach;
  }
}

class ChatMessagePage {
  const ChatMessagePage({
    required this.messages,
    required this.currentPage,
    required this.lastPage,
  });

  final List<ChatMessageEntity> messages;
  final int currentPage;
  final int lastPage;
}

sealed class ChatEvent {
  const ChatEvent();
}

class ChatMessageSent extends ChatEvent {
  const ChatMessageSent(this.message);

  final ChatMessageEntity message;
}

class ChatMessagesSeen extends ChatEvent {
  const ChatMessagesSeen({
    required this.conversationId,
    required this.readerId,
  });

  final String conversationId;
  final String readerId;
}
