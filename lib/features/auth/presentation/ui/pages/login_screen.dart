import 'package:fitlink_user/core/helpers/extensions.dart';
import 'package:fitlink_user/core/router/routes.dart';
import 'package:fitlink_user/core/theme/app_colors.dart';
import 'package:fitlink_user/core/theme/styles.dart';
import 'package:fitlink_user/features/auth/domain/entities/user_entity.dart';
import 'package:fitlink_user/features/auth/presentation/constants/auth_assets.dart';
import 'package:fitlink_user/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:fitlink_user/features/auth/presentation/ui/widgets/auth_background.dart';
import 'package:fitlink_user/features/auth/presentation/ui/widgets/auth_shared_widgets.dart';
import 'package:fitlink_user/features/auth/presentation/ui/widgets/auth_text_field.dart';
import 'package:fitlink_user/features/auth/presentation/ui/widgets/auth_top_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late final TextEditingController _phoneController;
  late final TextEditingController _passwordController;
  bool _obscurePassword = true;

  @override
  void initState() {
    super.initState();
    _phoneController = TextEditingController();
    _passwordController = TextEditingController();
  }

  @override
  void dispose() {
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
    );
  }

  void _onLogin() {
    final phone = _phoneController.text.replaceAll(' ', '');
    final password = _passwordController.text;

    if (phone.isEmpty || password.isEmpty) {
      _showMessage(context.l10n.authEnterCredentials);
      return;
    }

    context.read<AuthCubit>().login(phone: phone, password: password);
  }

  void _onGoogleLogin() {
    FocusScope.of(context).unfocus();
    context.read<AuthCubit>().signInWithGoogle();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state) {
        state.whenOrNull(
          loginSuccess: (user) {
            context.pushNamedAndRemoveUntil(
              user.role == UserRole.coach ? Routes.coachHome : Routes.home,
            );
          },
          loginFailure: _showMessage,
        );
      },
      builder: (context, state) {
        final isLoading = state.maybeWhen(
          loginLoading: () => true,
          orElse: () => false,
        );

        return Scaffold(
          backgroundColor: AppColors.background,
          body: AuthBackground(
            style: AuthBackgroundStyle.login,
            child: Column(
              children: [
                const AuthTopBar(),
                SizedBox(height: 48.h),
                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 24.h,
                    ),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: BoxConstraints(maxWidth: 358.w),
                        child: AuthCard(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                context.l10n.authWelcomeBack,
                                style: Styles.authScreenTitle,
                              ),
                              SizedBox(height: 4.h),
                              Text(
                                context.l10n.authSignInSubtitle,
                                style: Styles.authScreenSubtitle,
                              ),
                              SizedBox(height: 32.h),
                              AuthTextField(
                                label: context.l10n.authPhoneNumber,
                                hint: '01012345678',
                                controller: _phoneController,
                                keyboardType: TextInputType.phone,
                              ),
                              SizedBox(height: 24.h),
                              AuthTextField(
                                label: context.l10n.authPassword,
                                hint: '••••••••',
                                controller: _passwordController,
                                suffixIconPath: AuthAssets.eye,
                                obscureText: _obscurePassword,
                                onSuffixTap: () {
                                  setState(
                                    () => _obscurePassword = !_obscurePassword,
                                  );
                                },
                                labelTrailing: GestureDetector(
                                  onTap: () {
                                    ScaffoldMessenger.of(context)
                                      ..hideCurrentSnackBar()
                                      ..showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            context
                                                .l10n
                                                .authPasswordRecoveryUnavailable,
                                          ),
                                          behavior: SnackBarBehavior.floating,
                                        ),
                                      );
                                  },
                                  child: Text(
                                    context.l10n.authForgotPassword,
                                    style: Styles.authLink,
                                  ),
                                ),
                              ),
                              SizedBox(height: 24.h),
                              AuthPrimaryButton(
                                label: context.l10n.authSignIn,
                                isLoading: isLoading,
                                onPressed: isLoading ? null : _onLogin,
                              ),
                              SizedBox(height: 32.h),
                              const AuthDivider(),
                              SizedBox(height: 32.h),
                              SocialLoginButton(
                                isLoading: isLoading,
                                onPressed: isLoading ? null : _onGoogleLogin,
                              ),
                              SizedBox(height: 16.h),
                              AuthLinkText(
                                prefix: context.l10n.authNoAccount,
                                link: context.l10n.authRegister,
                                onLinkTap: () {
                                  context.pushNamed(Routes.roleSelection);
                                },
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
