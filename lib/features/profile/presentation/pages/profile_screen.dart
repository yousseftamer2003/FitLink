import 'package:fitlink_user/core/helpers/extensions.dart';
import 'package:fitlink_user/core/router/routes.dart';
import 'package:fitlink_user/core/theme/app_colors.dart';
import 'package:fitlink_user/core/localization/app_locale.dart';
import 'package:fitlink_user/core/theme/styles.dart';
import 'package:fitlink_user/core/widgets/async_state_views.dart';
import 'package:fitlink_user/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:fitlink_user/features/notifications/presentation/cubit/notifications_cubit.dart';
import 'package:fitlink_user/features/notifications/presentation/cubit/notifications_state.dart';
import 'package:fitlink_user/features/profile/domain/models/user_profile_model.dart';
import 'package:fitlink_user/features/profile/presentation/constants/profile_assets.dart';
import 'package:fitlink_user/features/profile/presentation/cubit/profile_cubit.dart';
import 'package:fitlink_user/features/profile/presentation/widgets/profile_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) {
        state.whenOrNull(
          logoutSuccess: () {
            context.pushNamedAndRemoveUntil(Routes.login);
          },
          logoutFailure: (message) {
            ScaffoldMessenger.of(context).hideCurrentSnackBar();
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(message),
                behavior: SnackBarBehavior.floating,
              ),
            );
          },
        );
      },
      child: BlocConsumer<ProfileCubit, ProfileState>(
        listener: (context, state) {
          state.whenOrNull(
            deleted: () {
              context.pushNamedAndRemoveUntil(Routes.onboarding);
            },
            failure: (message) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
              );
            },
          );
        },
        builder: (context, state) {
          return state.maybeWhen(
            loading: () => const Scaffold(body: AsyncLoadingView()),
            initial: () => const Scaffold(body: AsyncLoadingView()),
            failure: (message) => Scaffold(
              body: AsyncErrorView(
                message: message,
                onRetry: () => context.read<ProfileCubit>().load(),
              ),
            ),
            orElse: () {
              final user = state.maybeWhen(
                success: (user, _, _) => user,
                saving: () => null,
                deleting: () => null,
                orElse: () => null,
              );
              if (user == null) {
                return const Scaffold(body: AsyncLoadingView());
              }
              final profile = UserProfileModel.fromUser(user);
              return _ProfileBody(profile: profile);
            },
          );
        },
      ),
    );
  }
}

class _ProfileBody extends StatelessWidget {
  const _ProfileBody({required this.profile});

  final UserProfileModel profile;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 16.h),
                child: Row(
                  children: [
                    Expanded(child: Text('FitLink', style: Styles.brandLabel)),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 24.h),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  ProfileHeroCard(
                    profile: profile,
                    onEditPhoto: () => context.pushNamed(Routes.editProfile),
                  ),
                  SizedBox(height: 32.h),
                  ProfileStatsGrid(profile: profile),
                  SizedBox(height: 32.h),
                  ProfileSettingsCard(
                    children: [
                              ProfileMenuTile(
                                icon: Icons.translate_rounded,
                                label: context.l10n.languageToggleLabel,
                                trailing: Text(
                                  AppLocale.instance.isArabic
                                      ? 'العربية'
                                      : 'English',
                                  style: Styles.labelSm,
                                ),
                                onTap: () => AppLocale.instance.toggle(),
                              ),
                      ProfileMenuTile(
                        iconPath: ProfileAssets.menuPerson,
                        label: context.l10n.profilePersonalInfo,
                        showDivider: false,
                        onTap: () => context.pushNamed(Routes.editProfile),
                      ),
                      ProfileMenuTile(
                        iconPath: ProfileAssets.menuSubscription,
                        label: context.l10n.plansTitle,
                        onTap: () => context.pushNamed(Routes.userPlans),
                      ),
                      ProfileMenuTile(
                        icon: Icons.chat_bubble_outline_rounded,
                        label: context.l10n.commonMessages,
                        onTap: () => context.pushNamed(Routes.conversations),
                      ),
                      BlocBuilder<NotificationsCubit, NotificationsState>(
                        builder: (context, state) {
                          return ProfileMenuTile(
                            iconPath: ProfileAssets.menuNotifications,
                            label: context.l10n.commonNotifications,
                            showUnreadDot: state.hasUnread,
                            onTap: () => context.openNotifications(),
                          );
                        },
                      ),
                      ProfileMenuTile(
                        iconPath: ProfileAssets.menuLanguage,
                        label: context.l10n.profileLanguage,
                        trailing: Text(
                          profile.language,
                          style: Styles.labelLg.copyWith(
                            color: AppColors.onSurfaceVariant,
                          ),
                        ),
                        onTap: () => _showLanguageSheet(context),
                      ),
                      ProfileMenuTile(
                        iconPath: ProfileAssets.menuSupport,
                        label: context.l10n.profileDeleteAccount,
                        onTap: () => _confirmDelete(context),
                      ),
                    ],
                  ),
                  SizedBox(height: 32.h),
                  ProfileLogoutButton(onPressed: () => _confirmLogout(context)),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _confirmDelete(BuildContext context) {
    final controller = TextEditingController();
    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: AppColors.surfaceContainerLowest,
          title: Text(context.l10n.profileDeleteAccountTitle, style: Styles.titleLg),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                context.l10n.profileDeleteAccountBody,
                style: Styles.bodyMd,
              ),
              SizedBox(height: 12.h),
              TextField(
                controller: controller,
                obscureText: true,
                decoration: InputDecoration(hintText: context.l10n.authPassword),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: Text(context.l10n.commonCancel),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
                context.read<ProfileCubit>().deleteAccount(controller.text);
              },
              child: Text(
                context.l10n.commonDelete,
                style: Styles.labelLg.copyWith(color: AppColors.error),
              ),
            ),
          ],
        );
      },
    );
  }

  void _showLanguageSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.surfaceContainerLowest,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: Padding(
            padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 24.h),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(context.l10n.profileLanguage, style: Styles.titleLg),
                SizedBox(height: 8.h),
                Text(context.l10n.profileLanguageHint, style: Styles.bodyMd),
                SizedBox(height: 16.h),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(
                    context.l10n.langEnglish,
                    style: Styles.bodyLg.copyWith(color: AppColors.onSurface),
                  ),
                  trailing: AppLocale.instance.isArabic
                      ? null
                      : Icon(
                          Icons.check_rounded,
                          color: AppColors.primary,
                          size: 22.sp,
                        ),
                  onTap: () {
                    Navigator.pop(sheetContext);
                    AppLocale.instance.change(const Locale('en'));
                  },
                ),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(
                    context.l10n.langArabic,
                    style: Styles.bodyLg.copyWith(color: AppColors.onSurface),
                  ),
                  trailing: AppLocale.instance.isArabic
                      ? Icon(
                          Icons.check_rounded,
                          color: AppColors.primary,
                          size: 22.sp,
                        )
                      : null,
                  onTap: () {
                    Navigator.pop(sheetContext);
                    AppLocale.instance.change(const Locale('ar'));
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _confirmLogout(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: AppColors.surfaceContainerLowest,
          title: Text(context.l10n.profileLogoutTitle, style: Styles.titleLg),
          content: Text(
            context.l10n.profileLogoutClientBody,
            style: Styles.bodyMd,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: Text(
                context.l10n.commonCancel,
                style: Styles.labelLg.copyWith(
                  color: AppColors.onSurfaceVariant,
                ),
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
                context.read<AuthCubit>().logout();
              },
              child: Text(
                context.l10n.profileLogout,
                style: Styles.labelLg.copyWith(color: AppColors.error),
              ),
            ),
          ],
        );
      },
    );
  }
}
