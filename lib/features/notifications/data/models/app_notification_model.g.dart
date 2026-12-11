// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_notification_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AppNotificationModel _$AppNotificationModelFromJson(
  Map<String, dynamic> json,
) => AppNotificationModel(
  id: _asString(json['id']),
  type: _asType(json['type']),
  title: _asString(json['title']),
  body: _asString(json['body']),
  payload: _asMap(json['payload']),
  isRead: _asBool(json['is_read']),
  sentAt: _asDate(json['sent_at']),
);
