import 'package:fitlink_user/core/apis/api_result.dart';
import 'package:fitlink_user/core/networking/safe_api_call.dart';
import 'package:fitlink_user/features/notifications/data/models/app_notification_model.dart';
import 'package:fitlink_user/features/notifications/data/services/notifications_services.dart';
import 'package:fitlink_user/features/notifications/domain/models/app_notification.dart';
import 'package:fitlink_user/features/notifications/domain/repositories/notifications_repository.dart';

class NotificationsRepoImpl implements NotificationsRepository {
  NotificationsRepoImpl({required NotificationsServices notificationsServices})
    : _services = notificationsServices;

  final NotificationsServices _services;

  @override
  Future<ApiResult<NotificationInboxPage>> listNotifications({
    int page = 1,
  }) async {
    final result = await safeApiCall(() => _services.listNotifications(page));

    return result.when(
      success: (response) {
        final data = response.data;
        final meta = data['meta'];
        final metaMap = meta is Map ? Map<String, dynamic>.from(meta) : const {};
        final items = data['notifications'];
        final notifications = <AppNotification>[
          if (items is List)
            for (final item in items)
              if (item is Map)
                AppNotificationModel.fromJson(
                  Map<String, dynamic>.from(item),
                ).toEntity(),
        ];

        return ApiResult.success(
          NotificationInboxPage(
            notifications: notifications,
            unreadCount: _asInt(data['unread_count']),
            currentPage: _asInt(metaMap['current_page'], fallback: page),
            lastPage: _asInt(metaMap['last_page'], fallback: page),
          ),
        );
      },
      failure: ApiResult.failure,
    );
  }

  @override
  Future<ApiResult<int>> markAsRead(String notificationId) async {
    final result = await safeApiCall(
      () => _services.markAsRead(notificationId),
    );

    return result.when(
      success: (response) => ApiResult.success(
        _asInt(response.data['unread_count']),
      ),
      failure: ApiResult.failure,
    );
  }

  @override
  Future<ApiResult<int>> markAllAsRead() async {
    final result = await safeApiCall(_services.markAllAsRead);

    return result.when(
      success: (response) => ApiResult.success(
        _asInt(response.data['unread_count']),
      ),
      failure: ApiResult.failure,
    );
  }

  int _asInt(Object? value, {int fallback = 0}) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    return int.tryParse(value?.toString() ?? '') ?? fallback;
  }
}
