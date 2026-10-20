import 'package:fitlink_user/features/chat/domain/entities/chat_entities.dart';
import 'package:json_annotation/json_annotation.dart';

part 'chat_models.g.dart';

String _asString(Object? value) => value?.toString() ?? '';

bool _asBool(Object? value) {
  if (value is bool) return value;
  if (value is num) return value != 0;
  final text = value?.toString().toLowerCase();
  return text == '1' || text == 'true';
}

int _asInt(Object? value) {
  if (value is int) return value;
  if (value is num) return value.toInt();
  return int.tryParse(value?.toString() ?? '') ?? 0;
}

String _asType(Object? value) => value?.toString() == 'image' ? 'image' : 'text';

@JsonSerializable(createToJson: false)
class ChatParticipantModel {
  ChatParticipantModel({
    required this.id,
    required this.fullName,
    required this.role,
    this.profilePhotoUrl,
  });

  @JsonKey(fromJson: _asString)
  final String id;
  @JsonKey(name: 'full_name', fromJson: _asString)
  final String fullName;
  @JsonKey(fromJson: _asString)
  final String role;
  @JsonKey(name: 'profile_photo_url')
  final String? profilePhotoUrl;

  factory ChatParticipantModel.fromJson(Map<String, dynamic> json) =>
      _$ChatParticipantModelFromJson(json);

  ChatParticipantEntity toEntity() {
    return ChatParticipantEntity(
      id: id,
      fullName: fullName,
      role: role,
      profilePhotoUrl: profilePhotoUrl,
    );
  }
}

@JsonSerializable(createToJson: false)
class ChatMessageModel {
  ChatMessageModel({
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

  @JsonKey(fromJson: _asString)
  final String id;
  @JsonKey(name: 'conversation_id', fromJson: _asString)
  final String conversationId;
  @JsonKey(name: 'sender_id', fromJson: _asString)
  final String senderId;
  final String? message;
  @JsonKey(fromJson: _asType)
  final String type;
  @JsonKey(name: 'is_read', fromJson: _asBool)
  final bool isRead;
  @JsonKey(name: 'attachment_url')
  final String? attachmentUrl;
  @JsonKey(name: 'created_at', fromJson: _asString)
  final String createdAt;
  final ChatParticipantModel? sender;

  factory ChatMessageModel.fromJson(Map<String, dynamic> json) =>
      _$ChatMessageModelFromJson(json);

  ChatMessageEntity toEntity() {
    return ChatMessageEntity(
      id: id,
      conversationId: conversationId,
      senderId: senderId,
      message: message,
      type: type == 'image' ? ChatContentType.image : ChatContentType.text,
      isRead: isRead,
      attachmentUrl: attachmentUrl,
      createdAt: createdAt,
      sender: sender?.toEntity(),
    );
  }
}

@JsonSerializable(createToJson: false)
class ConversationModel {
  ConversationModel({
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

  @JsonKey(fromJson: _asString)
  final String id;
  @JsonKey(name: 'client_id', fromJson: _asString)
  final String clientId;
  @JsonKey(name: 'coach_id', fromJson: _asString)
  final String coachId;
  @JsonKey(fromJson: _asString)
  final String channel;
  @JsonKey(name: 'unread_count', fromJson: _asInt)
  final int unreadCount;
  @JsonKey(name: 'is_pinned', fromJson: _asBool)
  final bool isPinned;
  @JsonKey(name: 'last_message_at')
  final String? lastMessageAt;
  final ChatParticipantModel client;
  final ChatParticipantModel coach;
  @JsonKey(name: 'latest_message')
  final ChatMessageModel? latestMessage;

  factory ConversationModel.fromJson(Map<String, dynamic> json) =>
      _$ConversationModelFromJson(json);

  ConversationEntity toEntity() {
    return ConversationEntity(
      id: id,
      clientId: clientId,
      coachId: coachId,
      channel: channel,
      unreadCount: unreadCount,
      isPinned: isPinned,
      lastMessageAt: lastMessageAt,
      client: client.toEntity(),
      coach: coach.toEntity(),
      latestMessage: latestMessage?.toEntity(),
    );
  }
}

@JsonSerializable(createFactory: false, includeIfNull: false)
class SendChatMessageRequestModel {
  SendChatMessageRequestModel({
    this.conversationId,
    this.receiverId,
    required this.type,
    this.message,
  });

  @JsonKey(name: 'conversation_id')
  final String? conversationId;
  @JsonKey(name: 'receiver_id')
  final String? receiverId;
  final String type;
  final String? message;

  Map<String, dynamic> toJson() => _$SendChatMessageRequestModelToJson(this);
}
