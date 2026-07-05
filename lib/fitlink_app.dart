import 'package:fitlink_user/core/theme/app_theme.dart';
import 'package:fitlink_user/features/auth/presentation/pages/forgot_password_screen.dart';
import 'package:fitlink_user/features/auth/presentation/pages/login_screen.dart';
import 'package:fitlink_user/features/auth/presentation/pages/otp_verification_screen.dart';
import 'package:fitlink_user/features/auth/presentation/pages/register_screen.dart';
import 'package:fitlink_user/features/auth/presentation/pages/reset_password_screen.dart';
import 'package:fitlink_user/features/onboarding/presentation/cubit/onboarding_cubit.dart';
import 'package:fitlink_user/features/onboarding/presentation/pages/onboarding_screen.dart';
import 'package:fitlink_user/features/onboarding/presentation/pages/role_selection_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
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
          initialRoute: '/onboarding',
          routes: {
            '/onboarding': (_) => BlocProvider(
              create: (_) => OnboardingCubit(),
              child: const OnboardingScreen(),
            ),
            '/role-selection': (_) => const RoleSelectionScreen(),
            '/login': (_) => const LoginScreen(),
            '/register': (_) => const RegisterScreen(),
            '/forgot-password': (_) => const ForgotPasswordScreen(),
            '/otp-verification': (_) => const OtpVerificationScreen(),
            '/reset-password': (_) => const ResetPasswordScreen(),
          },
        );
      },
    );
  }
}
