import 'package:fitlink_user/features/notifications/domain/mock_notifications_data.dart';
import 'package:fitlink_user/features/notifications/domain/models/app_notification.dart';
import 'package:fitlink_user/features/notifications/presentation/cubit/notifications_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NotificationsCubit extends Cubit<NotificationsState> {
  NotificationsCubit()
      : super(NotificationsState(items: MockNotificationsData.items()));

  void setFilter(NotificationFilter filter) {
    if (state.filter == filter) return;
    emit(state.copyWith(filter: filter));
  }

  void markAsRead(String id) {
    emit(
      state.copyWith(
        items: state.items
            .map(
              (item) => item.id == id && !item.isRead
                  ? item.copyWith(isRead: true)
                  : item,
            )
            .toList(),
      ),
    );
  }

  void markAllAsRead() {
    if (!state.hasUnread) return;
    emit(
      state.copyWith(
        items: state.items
            .map((item) => item.isRead ? item : item.copyWith(isRead: true))
            .toList(),
      ),
    );
  }

  Future<void> refresh() async {
    emit(state.copyWith(isRefreshing: true));
    await Future<void>.delayed(const Duration(milliseconds: 400));
    emit(
      state.copyWith(
        items: MockNotificationsData.items(),
        isRefreshing: false,
      ),
    );
  }
}
