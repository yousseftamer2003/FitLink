import 'package:fitlink_user/core/apis/api_result.dart';
import 'package:fitlink_user/features/notifications/domain/models/app_notification.dart';

/// One page of the inbox plus the account's unread total.
class NotificationInboxPage {
  const NotificationInboxPage({
    required this.notifications,
    required this.unreadCount,
    required this.currentPage,
    required this.lastPage,
  });

  final List<AppNotification> notifications;
  final int unreadCount;
  final int currentPage;
  final int lastPage;

  bool get hasMore => currentPage < lastPage;
}

abstract class NotificationsRepository {
  Future<ApiResult<NotificationInboxPage>> listNotifications({int page = 1});

  Future<ApiResult<int>> markAsRead(String notificationId);

  Future<ApiResult<int>> markAllAsRead();
}
