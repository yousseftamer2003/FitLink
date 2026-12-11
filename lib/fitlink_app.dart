import 'package:fitlink_user/core/apis/api_result.dart';
import 'package:fitlink_user/core/di/dependency_injection.dart';
import 'package:fitlink_user/core/helpers/local_storage_helper.dart';
import 'package:fitlink_user/core/localization/app_locale.dart';
import 'package:fitlink_user/core/router/app_navigator.dart';
import 'package:fitlink_user/core/router/app_router.dart';
import 'package:fitlink_user/core/router/routes.dart';
import 'package:fitlink_user/core/theme/app_theme.dart';
import 'package:fitlink_user/core/widgets/async_state_views.dart';
import 'package:fitlink_user/features/auth/domain/entities/user_entity.dart';
import 'package:fitlink_user/features/auth/domain/repositories/auth_repository.dart';
import 'package:fitlink_user/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fitlink_user/core/helpers/extensions.dart';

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
              onGenerateRoute: AppRouter().generateRoute,
              locale: AppLocale.instance.locale,
              supportedLocales: AppLocale.supportedLocales,
              localizationsDelegates: AppLocalizations.localizationsDelegates,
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
