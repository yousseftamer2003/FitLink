import 'package:fitlink_user/core/helpers/local_storage_helper.dart';
import 'package:fitlink_user/core/router/app_router.dart';
import 'package:fitlink_user/core/router/routes.dart';
import 'package:fitlink_user/core/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FitlinkApp extends StatelessWidget {
  const FitlinkApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(390, 884),
      minTextAdapt: true,
      builder: (context, child) {
        return MaterialApp(
          title: 'FitLink',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          initialRoute: LocalStorageHelper.getToken()?.isNotEmpty == true
              ? (LocalStorageHelper.getRole() == 'coach'
                  ? Routes.coachHome
                  : Routes.home)
              : Routes.onboarding,
          onGenerateRoute: AppRouter().generateRoute,
        );
      },
    );
  }
}
