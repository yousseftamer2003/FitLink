import 'package:fitlink_user/core/apis/api_result.dart';
import 'package:fitlink_user/core/di/dependency_injection.dart';
import 'package:fitlink_user/core/helpers/local_storage_helper.dart';
import 'package:fitlink_user/core/localization/app_locale.dart';
import 'package:fitlink_user/core/notifications/push_notifications.dart';
import 'package:fitlink_user/core/router/app_navigator.dart';
import 'package:fitlink_user/core/router/app_router.dart';
import 'package:fitlink_user/core/router/routes.dart';
import 'package:fitlink_user/core/theme/app_theme.dart';
import 'package:fitlink_user/core/widgets/app_snackbar.dart';
import 'package:fitlink_user/core/widgets/async_state_views.dart';
import 'package:fitlink_user/features/auth/domain/entities/user_entity.dart';
import 'package:fitlink_user/features/auth/domain/repositories/auth_repository.dart';
import 'package:fitlink_user/l10n/generated/app_localizations.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fitlink_user/core/helpers/extensions.dart';
import 'dart:async';

class FitlinkApp extends StatelessWidget {
  const FitlinkApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(390, 844),
      minTextAdapt: true,
      builder: (context, child) {
        return AnimatedBuilder(
          animation: AppLocale.instance,
          builder: (context, child) {
            return MaterialApp(
              title: 'FitLink',
              debugShowCheckedModeBanner: false,
              theme: AppTheme.light,
              navigatorKey: AppNavigator.key,
              scaffoldMessengerKey: AppNavigator.messengerKey,
              onGenerateRoute: AppRouter().generateRoute,
              locale: AppLocale.instance.locale,
              supportedLocales: AppLocale.supportedLocales,
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              builder: (context, child) =>
                  PushMessageBanner(child: child ?? const SizedBox.shrink()),
              home: const SessionBootstrap(),
            );
          },
        );
      },
    );
  }
}

class SessionBootstrap extends StatefulWidget {
  const SessionBootstrap({super.key});

  @override
  State<SessionBootstrap> createState() => _SessionBootstrapState();
}

class _SessionBootstrapState extends State<SessionBootstrap> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _bootstrap());
  }

  Future<void> _bootstrap() async {
    final token = LocalStorageHelper.getToken();
    if (token == null || token.isEmpty) {
      final route = LocalStorageHelper.isOnboardingCompleted()
          ? Routes.roleSelection
          : Routes.onboarding;
      if (!mounted) return;
      Navigator.of(context).pushReplacementNamed(route);
      return;
    }

    final result = await getIt<AuthRepository>().getUser();
    if (!mounted) return;
    result.when(
      success: (user) {
        if (user.status == 'inactive' || user.approvalStatus == 'pending') {
          LocalStorageHelper.clearToken();
          LocalStorageHelper.clearRole();
          Navigator.of(context).pushReplacementNamed(
            Routes.login,
            arguments: user.role,
          );
          return;
        }
        LocalStorageHelper.saveRole(user.role.name);
        // An account that already signed in before this build still needs the
        // notification permission and its token on the server.
        unawaited(getIt<PushNotifications>().ensurePermission());
        Navigator.of(context).pushReplacementNamed(
          user.role == UserRole.coach ? Routes.coachHome : Routes.home,
        );
      },
      failure: (_) {
        LocalStorageHelper.clearToken();
        LocalStorageHelper.clearRole();
        Navigator.of(context).pushReplacementNamed(Routes.login);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: AsyncLoadingView(message: context.l10n.commonLoadingBrand));
  }
}

/// Shows a push that arrives while the app is open. Android hands those to the
/// app instead of the notification tray, so without this the message vanished
/// whenever someone was looking at the app.
class PushMessageBanner extends StatefulWidget {
  const PushMessageBanner({super.key, required this.child});

  final Widget child;

  @override
  State<PushMessageBanner> createState() => _PushMessageBannerState();
}

class _PushMessageBannerState extends State<PushMessageBanner> {
  StreamSubscription<RemoteMessage>? _subscription;

  @override
  void initState() {
    super.initState();
    _subscription = getIt<PushNotifications>().foregroundMessages.listen(
      _showMessage,
    );
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }

  void _showMessage(RemoteMessage message) {
    final title =
        message.notification?.title ?? message.data['title']?.toString() ?? '';
    final body =
        message.notification?.body ?? message.data['body']?.toString() ?? '';
    final text = [title, body]
        .where((part) => part.trim().isNotEmpty)
        .join(': ');

    final messenger = AppNavigator.messenger;
    if (messenger == null || text.isEmpty) return;

    AppSnackbar.showOn(messenger, text, AppSnackbarType.info);
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
