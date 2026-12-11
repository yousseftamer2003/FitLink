/// What a stored notification is about, as the backend labels it.
enum NotificationType { message, reminder, announcement }

/// The chips above the list.
enum NotificationFilter { all, message, reminder, announcement }

/// One notification the backend stored for this account, shown behind the
/// bell icon with its Arabic title and body.
class AppNotification {
  const AppNotification({
    required this.id,
    required this.type,
    required this.title,
    required this.body,
    required this.createdAt,
    required this.isRead,
    this.conversationId,
    this.payload = const {},
  });

  final String id;
  final NotificationType type;
  final String title;
  final String body;
  final DateTime createdAt;
  final bool isRead;

  /// Set on a chat notification, so tapping it opens that conversation.
  final String? conversationId;

  final Map<String, dynamic> payload;

  AppNotification copyWith({
    String? id,
    NotificationType? type,
    String? title,
    String? body,
    DateTime? createdAt,
    bool? isRead,
    String? conversationId,
    Map<String, dynamic>? payload,
  }) {
    return AppNotification(
      id: id ?? this.id,
      type: type ?? this.type,
      title: title ?? this.title,
      body: body ?? this.body,
      createdAt: createdAt ?? this.createdAt,
      isRead: isRead ?? this.isRead,
      conversationId: conversationId ?? this.conversationId,
      payload: payload ?? this.payload,
    );
  }
}
