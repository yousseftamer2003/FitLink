import 'package:fitlink_user/core/localization/app_locale.dart';
import 'package:fitlink_user/features/notifications/domain/models/app_notification.dart';
import 'package:fitlink_user/features/notifications/presentation/cubit/notifications_cubit.dart';
import 'package:fitlink_user/features/notifications/presentation/pages/notifications_screen.dart';
import 'package:fitlink_user/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/notifications_fakes.dart';

Widget wrap(NotificationsCubit cubit) {
  return ScreenUtilInit(
    designSize: const Size(390, 844),
    builder: (context, child) {
      return MaterialApp(
        locale: const Locale('ar'),
        supportedLocales: AppLocale.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: BlocProvider.value(
          value: cubit,
          child: const NotificationsScreen(),
        ),
      );
    },
  );
}

void main() {
  testWidgets('shows the stored notifications with their arabic copy', (
    tester,
  ) async {
    final repository = FakeNotificationsRepository(
      items: [
        notification(
          id: 'a',
          title: 'رسالة من الكابتن يوسف',
          body: 'تمرين النهاردة جاهز.',
          type: NotificationType.message,
        ),
        notification(
          id: 'b',
          title: 'فيت لينك',
          body: 'وقت تمرين النهاردة 💪',
          type: NotificationType.reminder,
        ),
        notification(
          id: 'c',
          title: 'خطة جديدة',
          body: 'الكابتن يقدر يضيف وجبات لخطتك.',
          type: NotificationType.announcement,
          age: const Duration(days: 2),
        ),
      ],
      unreadCount: 3,
    );

    final cubit = NotificationsCubit(notificationsRepository: repository);

    await tester.pumpWidget(wrap(cubit));
    await tester.pumpAndSettle();

    expect(find.text('رسالة من الكابتن يوسف'), findsOneWidget);
    expect(find.text('تمرين النهاردة جاهز.'), findsOneWidget);

    final l10n = await AppLocalizations.delegate.load(const Locale('ar'));
    expect(find.text(l10n.ntToday), findsOneWidget);
    expect(find.text(l10n.ntMarkAllRead), findsOneWidget);

    // The older notification sits in the "earlier" section, below the fold.
    await tester.drag(find.byType(CustomScrollView), const Offset(0, -600));
    await tester.pumpAndSettle();

    expect(find.text(l10n.ntEarlier), findsOneWidget);
    expect(find.text('خطة جديدة'), findsOneWidget);
  });

  testWidgets('tapping a notification marks it read', (tester) async {
    final repository = FakeNotificationsRepository(
      items: [
        notification(
          id: 'a',
          title: 'إعلان من فيت لينك',
          type: NotificationType.announcement,
        ),
      ],
      unreadCount: 1,
    );

    final cubit = NotificationsCubit(notificationsRepository: repository);

    await tester.pumpWidget(wrap(cubit));
    await tester.pumpAndSettle();

    await tester.tap(find.text('إعلان من فيت لينك'));
    await tester.pumpAndSettle();

    expect(repository.markedRead, ['a']);
    expect(cubit.state.unreadCount, 0);
  });

  testWidgets('shows the arabic empty state when nothing is stored', (
    tester,
  ) async {
    final repository = FakeNotificationsRepository();
    final cubit = NotificationsCubit(notificationsRepository: repository);

    await tester.pumpWidget(wrap(cubit));
    await tester.pumpAndSettle();

    final l10n = await AppLocalizations.delegate.load(const Locale('ar'));

    expect(find.text(l10n.ntAllCaughtUp), findsOneWidget);
    expect(find.text(l10n.ntEmptyAll), findsOneWidget);
  });
}
