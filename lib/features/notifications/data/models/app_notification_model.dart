import 'package:fitlink_user/features/notifications/domain/models/app_notification.dart';
import 'package:json_annotation/json_annotation.dart';

part 'app_notification_model.g.dart';

String _asString(Object? value) => value?.toString() ?? '';

bool _asBool(Object? value) {
  if (value is bool) return value;
  if (value is num) return value != 0;
  final text = value?.toString().toLowerCase();
  return text == '1' || text == 'true';
}

Map<String, dynamic> _asMap(Object? value) {
  if (value is Map<String, dynamic>) return value;
  if (value is Map) return Map<String, dynamic>.from(value);
  return const {};
}

NotificationType _asType(Object? value) {
  switch (value?.toString()) {
    case 'chat_message':
      return NotificationType.message;
    case 'workout_reminder':
      return NotificationType.reminder;
    default:
      return NotificationType.announcement;
  }
}

DateTime _asDate(Object? value) {
  final parsed = DateTime.tryParse(value?.toString() ?? '');
  return (parsed ?? DateTime.now()).toLocal();
}

@JsonSerializable(createToJson: false)
class AppNotificationModel {
  AppNotificationModel({
    required this.id,
    required this.type,
    required this.title,
    required this.body,
    required this.payload,
    required this.isRead,
    required this.sentAt,
  });

  @JsonKey(fromJson: _asString)
  final String id;
  @JsonKey(fromJson: _asType)
  final NotificationType type;
  @JsonKey(fromJson: _asString)
  final String title;
  @JsonKey(fromJson: _asString)
  final String body;
  @JsonKey(fromJson: _asMap)
  final Map<String, dynamic> payload;
  @JsonKey(name: 'is_read', fromJson: _asBool)
  final bool isRead;
  @JsonKey(name: 'sent_at', fromJson: _asDate)
  final DateTime sentAt;

  factory AppNotificationModel.fromJson(Map<String, dynamic> json) =>
      _$AppNotificationModelFromJson(json);

  AppNotification toEntity() {
    final conversationId = payload['conversation_id'];

    return AppNotification(
      id: id,
      type: type,
      title: title,
      body: body,
      createdAt: sentAt,
      isRead: isRead,
      conversationId: conversationId?.toString(),
      payload: payload,
    );
  }
}
