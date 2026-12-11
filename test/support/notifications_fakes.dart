import 'package:fitlink_user/core/apis/api_result.dart';
import 'package:fitlink_user/core/apis/api_error_model.dart';
import 'package:fitlink_user/features/notifications/domain/models/app_notification.dart';
import 'package:fitlink_user/features/notifications/domain/repositories/notifications_repository.dart';
import 'package:flutter_test/flutter_test.dart';

class FakeNotificationsRepository implements NotificationsRepository {
  FakeNotificationsRepository({
    List<AppNotification>? items,
    this.unreadCount = 0,
    this.failListing = false,
  }) : items = items ?? [];

  List<AppNotification> items;
  int unreadCount;
  bool failListing;

  final List<String> markedRead = [];
  int markAllCalls = 0;

  @override
  Future<ApiResult<NotificationInboxPage>> listNotifications({
    int page = 1,
  }) async {
    if (failListing) {
      return ApiResult.failure(ApiErrorModel(message: 'تعذر التحميل'));
    }

    return ApiResult.success(
      NotificationInboxPage(
        notifications: items,
        unreadCount: unreadCount,
        currentPage: page,
        lastPage: page,
      ),
    );
  }

  @override
  Future<ApiResult<int>> markAsRead(String notificationId) async {
    markedRead.add(notificationId);
    items = [
      for (final item in items)
        if (item.id == notificationId) item.copyWith(isRead: true) else item,
    ];
    unreadCount = items.where((item) => !item.isRead).length;

    return ApiResult.success(unreadCount);
  }

  @override
  Future<ApiResult<int>> markAllAsRead() async {
    markAllCalls++;
    items = [for (final item in items) item.copyWith(isRead: true)];
    unreadCount = 0;

    return ApiResult.success(0);
  }
}

AppNotification notification({
  required String id,
  String title = 'عنوان',
  String body = 'نص',
  NotificationType type = NotificationType.message,
  bool isRead = false,
  Duration age = const Duration(minutes: 5),
  String? conversationId,
}) {
  return AppNotification(
    id: id,
    type: type,
    title: title,
    body: body,
    createdAt: DateTime.now().subtract(age),
    isRead: isRead,
    conversationId: conversationId,
  );
}
