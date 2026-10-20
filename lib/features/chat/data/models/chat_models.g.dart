// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ChatParticipantModel _$ChatParticipantModelFromJson(
  Map<String, dynamic> json,
) => ChatParticipantModel(
  id: _asString(json['id']),
  fullName: _asString(json['full_name']),
  role: _asString(json['role']),
  profilePhotoUrl: json['profile_photo_url'] as String?,
);

ChatMessageModel _$ChatMessageModelFromJson(Map<String, dynamic> json) =>
    ChatMessageModel(
      id: _asString(json['id']),
      conversationId: _asString(json['conversation_id']),
      senderId: _asString(json['sender_id']),
      type: _asType(json['type']),
      isRead: _asBool(json['is_read']),
      createdAt: _asString(json['created_at']),
      message: json['message'] as String?,
      attachmentUrl: json['attachment_url'] as String?,
      sender: json['sender'] == null
          ? null
          : ChatParticipantModel.fromJson(
              json['sender'] as Map<String, dynamic>,
            ),
    );

ConversationModel _$ConversationModelFromJson(
  Map<String, dynamic> json,
) => ConversationModel(
  id: _asString(json['id']),
  clientId: _asString(json['client_id']),
  coachId: _asString(json['coach_id']),
  channel: _asString(json['channel']),
  unreadCount: _asInt(json['unread_count']),
  isPinned: _asBool(json['is_pinned']),
  client: ChatParticipantModel.fromJson(json['client'] as Map<String, dynamic>),
  coach: ChatParticipantModel.fromJson(json['coach'] as Map<String, dynamic>),
  lastMessageAt: json['last_message_at'] as String?,
  latestMessage: json['latest_message'] == null
      ? null
      : ChatMessageModel.fromJson(
          json['latest_message'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$SendChatMessageRequestModelToJson(
  SendChatMessageRequestModel instance,
) => <String, dynamic>{
  'conversation_id': ?instance.conversationId,
  'receiver_id': ?instance.receiverId,
  'type': instance.type,
  'message': ?instance.message,
};
