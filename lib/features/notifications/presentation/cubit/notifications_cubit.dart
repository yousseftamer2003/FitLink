import 'package:fitlink_user/core/apis/api_result.dart';
import 'package:fitlink_user/features/notifications/domain/models/app_notification.dart';
import 'package:fitlink_user/features/notifications/domain/repositories/notifications_repository.dart';
import 'package:fitlink_user/features/notifications/presentation/cubit/notifications_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Backs the bell screen: loads the stored notifications, keeps the unread
/// count, and marks items read on the server as they are opened.
class NotificationsCubit extends Cubit<NotificationsState> {
  NotificationsCubit({required NotificationsRepository notificationsRepository})
    : _repository = notificationsRepository,
      super(const NotificationsState());

  final NotificationsRepository _repository;

  /// Fetches the first page. [silent] keeps the current list on screen while
  /// the request runs, which is what opening the screen wants.
  Future<void> load({bool silent = false}) async {
    if (!silent) {
      emit(state.copyWith(isLoading: true, errorMessage: null));
    }

    final result = await _repository.listNotifications();

    result.when(
      success: (page) => emit(
        state.copyWith(
          items: page.notifications,
          unreadCount: page.unreadCount,
          isLoading: false,
          isRefreshing: false,
          errorMessage: null,
        ),
      ),
      failure: (error) => emit(
        state.copyWith(
          isLoading: false,
          isRefreshing: false,
          errorMessage: error.message,
        ),
      ),
    );
  }

  Future<void> refresh() async {
    emit(state.copyWith(isRefreshing: true, errorMessage: null));
    await load(silent: true);
  }

  void setFilter(NotificationFilter filter) {
    if (state.filter == filter) return;
    emit(state.copyWith(filter: filter));
  }

  /// Marks one notification read, on screen first and then on the server.
  Future<void> markAsRead(String id) async {
    final index = state.items.indexWhere((item) => item.id == id);

    if (index == -1 || state.items[index].isRead) {
      return;
    }

    final previousItems = state.items;
    final previousUnread = state.unreadCount;

    emit(
      state.copyWith(
        items: [
          for (final item in state.items)
            if (item.id == id) item.copyWith(isRead: true) else item,
        ],
        unreadCount: previousUnread > 0 ? previousUnread - 1 : 0,
      ),
    );

    final result = await _repository.markAsRead(id);

    result.when(
      success: (unreadCount) => emit(state.copyWith(unreadCount: unreadCount)),
      failure: (_) => emit(
        state.copyWith(items: previousItems, unreadCount: previousUnread),
      ),
    );
  }

  Future<void> markAllAsRead() async {
    if (!state.hasUnread || state.isMarkingAllRead) {
      return;
    }

    final previousItems = state.items;
    final previousUnread = state.unreadCount;

    emit(
      state.copyWith(
        items: [
          for (final item in state.items) item.copyWith(isRead: true),
        ],
        unreadCount: 0,
        isMarkingAllRead: true,
      ),
    );

    final result = await _repository.markAllAsRead();

    result.when(
      success: (unreadCount) => emit(
        state.copyWith(unreadCount: unreadCount, isMarkingAllRead: false),
      ),
      failure: (_) => emit(
        state.copyWith(
          items: previousItems,
          unreadCount: previousUnread,
          isMarkingAllRead: false,
        ),
      ),
    );
  }
}
