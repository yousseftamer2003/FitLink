import 'package:fitlink_user/features/notifications/domain/models/app_notification.dart';

class MockNotificationsData {
  MockNotificationsData._();

  static List<AppNotification> items({DateTime? now}) {
    final current = now ?? DateTime.now();
    return [
      AppNotification(
        id: 'n1',
        type: NotificationType.message,
        title: 'New message from Coach Youssef',
        body: 'He replied to your strength-plan question.',
        createdAt: current.subtract(const Duration(minutes: 12)),
        isRead: false,
        actionLabel: 'Open chat',
        coachId: '4',
      ),
      AppNotification(
        id: 'n2',
        type: NotificationType.booking,
        title: 'Session confirmed with Sarah Johnson',
        body: 'Tomorrow at 7:00 AM · HIIT · cancellation window 12 hours.',
        createdAt: current.subtract(const Duration(hours: 2)),
        isRead: false,
        actionLabel: 'View coach',
        coachId: '1',
      ),
      AppNotification(
        id: 'n3',
        type: NotificationType.payment,
        title: 'Payment received',
        body: '\$50.00 held for your session with Coach Youssef.',
        createdAt: current.subtract(const Duration(hours: 5)),
        isRead: false,
        actionLabel: 'View details',
        coachId: '4',
      ),
      AppNotification(
        id: 'n4',
        type: NotificationType.booking,
        title: 'Omar Farooq proposed a new time',
        body: 'Yoga · Friday 6:30 PM instead of 6:00 PM.',
        createdAt: current.subtract(const Duration(days: 1, hours: 3)),
        isRead: true,
        actionLabel: 'View coach',
        coachId: '2',
      ),
      AppNotification(
        id: 'n5',
        type: NotificationType.system,
        title: 'Complete your profile',
        body: 'Add a photo so coaches can recognize you before the first session.',
        createdAt: current.subtract(const Duration(days: 2)),
        isRead: true,
        actionLabel: 'Edit profile',
      ),
      AppNotification(
        id: 'n6',
        type: NotificationType.message,
        title: 'Coach Amira sent a training note',
        body: 'Warm-up cues for tomorrow’s calisthenics session.',
        createdAt: current.subtract(const Duration(days: 3)),
        isRead: true,
        actionLabel: 'Open chat',
        coachId: '5',
      ),
    ];
  }
}
