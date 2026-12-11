import 'package:fitlink_user/features/notifications/domain/models/app_notification.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'notifications_state.freezed.dart';

@freezed
abstract class NotificationsState with _$NotificationsState {
  const NotificationsState._();

  const factory NotificationsState({
    @Default([]) List<AppNotification> items,
    @Default(NotificationFilter.all) NotificationFilter filter,
    @Default(0) int unreadCount,
    @Default(true) bool isLoading,
    @Default(false) bool isRefreshing,
    @Default(false) bool isMarkingAllRead,
    String? errorMessage,
  }) = _NotificationsState;

  List<AppNotification> get visibleItems {
    switch (filter) {
      case NotificationFilter.all:
        return items;
      case NotificationFilter.message:
        return items
            .where((item) => item.type == NotificationType.message)
            .toList();
      case NotificationFilter.reminder:
        return items
            .where((item) => item.type == NotificationType.reminder)
            .toList();
      case NotificationFilter.announcement:
        return items
            .where((item) => item.type == NotificationType.announcement)
            .toList();
    }
  }

  List<AppNotification> get todayItems {
    final now = DateTime.now();
    return visibleItems
        .where((item) => _isSameDay(item.createdAt, now))
        .toList();
  }

  List<AppNotification> get earlierItems {
    final now = DateTime.now();
    return visibleItems
        .where((item) => !_isSameDay(item.createdAt, now))
        .toList();
  }

  bool get hasUnread => unreadCount > 0;

  bool get isEmpty => !isLoading && visibleItems.isEmpty;

  static bool _isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }
}
