import 'package:fitlink_user/features/notifications/domain/models/app_notification.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'notifications_state.freezed.dart';

@freezed
abstract class NotificationsState with _$NotificationsState {
  const NotificationsState._();

  const factory NotificationsState({
    @Default([]) List<AppNotification> items,
    @Default(NotificationFilter.all) NotificationFilter filter,
    @Default(false) bool isRefreshing,
  }) = _NotificationsState;

  List<AppNotification> get visibleItems {
    switch (filter) {
      case NotificationFilter.all:
        return items;
      case NotificationFilter.booking:
        return items
            .where((item) => item.type == NotificationType.booking)
            .toList();
      case NotificationFilter.message:
        return items
            .where((item) => item.type == NotificationType.message)
            .toList();
      case NotificationFilter.payment:
        return items
            .where((item) => item.type == NotificationType.payment)
            .toList();
    }
  }

  List<AppNotification> get todayItems {
    final now = DateTime.now();
    return visibleItems.where((item) => _isSameDay(item.createdAt, now)).toList();
  }

  List<AppNotification> get earlierItems {
    final now = DateTime.now();
    return visibleItems
        .where((item) => !_isSameDay(item.createdAt, now))
        .toList();
  }

  int get unreadCount => items.where((item) => !item.isRead).length;

  bool get hasUnread => unreadCount > 0;

  static bool _isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }
}
