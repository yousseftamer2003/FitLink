import 'package:fitlink_user/features/notifications/domain/models/app_notification.dart';
import 'package:fitlink_user/features/notifications/presentation/cubit/notifications_cubit.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/notifications_fakes.dart';

void main() {
  test('load fills the list and the unread count from the server', () async {
    final repository = FakeNotificationsRepository(
      items: [
        notification(id: 'a', title: 'رسالة من الكابتن'),
        notification(id: 'b', isRead: true),
      ],
      unreadCount: 1,
    );

    final cubit = NotificationsCubit(notificationsRepository: repository);

    await cubit.load();

    expect(cubit.state.isLoading, isFalse);
    expect(cubit.state.items, hasLength(2));
    expect(cubit.state.unreadCount, 1);
    expect(cubit.state.hasUnread, isTrue);
    expect(cubit.state.errorMessage, isNull);
  });

  test('load keeps the error message when the request fails', () async {
    final cubit = NotificationsCubit(
      notificationsRepository: FakeNotificationsRepository(failListing: true),
    );

    await cubit.load();

    expect(cubit.state.isLoading, isFalse);
    expect(cubit.state.errorMessage, 'تعذر التحميل');
  });

  test('marking one read updates the row and asks the server', () async {
    final repository = FakeNotificationsRepository(
      items: [notification(id: 'a'), notification(id: 'b')],
      unreadCount: 2,
    );
    final cubit = NotificationsCubit(notificationsRepository: repository);

    await cubit.load();
    await cubit.markAsRead('a');

    expect(repository.markedRead, ['a']);
    expect(cubit.state.items.first.isRead, isTrue);
    expect(cubit.state.unreadCount, 1);
  });

  test('marking all read clears the badge', () async {
    final repository = FakeNotificationsRepository(
      items: [notification(id: 'a'), notification(id: 'b')],
      unreadCount: 2,
    );
    final cubit = NotificationsCubit(notificationsRepository: repository);

    await cubit.load();
    await cubit.markAllAsRead();

    expect(repository.markAllCalls, 1);
    expect(cubit.state.unreadCount, 0);
    expect(cubit.state.items.every((item) => item.isRead), isTrue);
  });

  test('the filters keep only their own kind', () async {
    final repository = FakeNotificationsRepository(
      items: [
        notification(id: 'a', type: NotificationType.message),
        notification(id: 'b', type: NotificationType.reminder),
        notification(id: 'c', type: NotificationType.announcement),
      ],
      unreadCount: 3,
    );
    final cubit = NotificationsCubit(notificationsRepository: repository);

    await cubit.load();

    cubit.setFilter(NotificationFilter.reminder);
    expect(cubit.state.visibleItems.map((item) => item.id), ['b']);

    cubit.setFilter(NotificationFilter.announcement);
    expect(cubit.state.visibleItems.map((item) => item.id), ['c']);

    cubit.setFilter(NotificationFilter.all);
    expect(cubit.state.visibleItems, hasLength(3));
  });
}
