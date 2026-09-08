import 'package:fitlink_user/core/helpers/extensions.dart';
import 'package:fitlink_user/core/router/routes.dart';
import 'package:fitlink_user/core/theme/app_colors.dart';
import 'package:fitlink_user/core/theme/styles.dart';
import 'package:fitlink_user/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:fitlink_user/features/notifications/presentation/cubit/notifications_cubit.dart';
import 'package:fitlink_user/features/notifications/presentation/cubit/notifications_state.dart';
import 'package:fitlink_user/features/profile/domain/mock_user_profile_data.dart';
import 'package:fitlink_user/features/profile/presentation/constants/profile_assets.dart';
import 'package:fitlink_user/features/profile/presentation/widgets/profile_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final profile = MockUserProfileData.profile;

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
      child: Scaffold(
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
                        iconPath: ProfileAssets.menuPerson,
                        label: 'Personal Information',
                        showDivider: false,
                        onTap: () => context.pushNamed(Routes.editProfile),
                      ),
                      ProfileMenuTile(
                        iconPath: ProfileAssets.menuWallet,
                        label: 'My Wallet',
                        trailing: Text(
                          '\$${profile.walletBalance.toStringAsFixed(2)}',
                          style: Styles.labelLg.copyWith(
                            color: AppColors.onSurfaceVariant,
                          ),
                        ),
                        onTap: () => _showComingSoon(context, 'My Wallet'),
                      ),
                      ProfileMenuTile(
                        iconPath: ProfileAssets.menuSubscription,
                        label: 'Subscription',
                        trailing: profile.hasActiveSubscription
                            ? Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 8.w,
                                  vertical: 2.h,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.primary.withValues(
                                    alpha: 0.1,
                                  ),
                                  borderRadius: BorderRadius.circular(4.r),
                                ),
                                child: Text(
                                  'Active',
                                  style: Styles.labelSm.copyWith(
                                    color: AppColors.primary,
                                  ),
                                ),
                              )
                            : null,
                        onTap: () => _showComingSoon(context, 'Subscription'),
                      ),
                      BlocBuilder<NotificationsCubit, NotificationsState>(
                        builder: (context, state) {
                          return ProfileMenuTile(
                            iconPath: ProfileAssets.menuNotifications,
                            label: 'Notifications',
                            showUnreadDot: state.hasUnread,
                            onTap: () => context.openNotifications(),
                          );
                        },
                      ),
                      ProfileMenuTile(
                        iconPath: ProfileAssets.menuLanguage,
                        label: 'Language',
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
                        label: 'Support',
                        onTap: () => _showComingSoon(context, 'Support'),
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
    ),
    );
  }

  void _showComingSoon(BuildContext context, String feature) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$feature will be available in a later update.'),
        behavior: SnackBarBehavior.floating,
      ),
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
                Text('Language', style: Styles.titleLg),
                SizedBox(height: 8.h),
                Text(
                  'Localization will be wired in a later update.',
                  style: Styles.bodyMd,
                ),
                SizedBox(height: 16.h),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(
                    'English',
                    style: Styles.bodyLg.copyWith(color: AppColors.onSurface),
                  ),
                  trailing: Icon(
                    Icons.check_rounded,
                    color: AppColors.primary,
                    size: 22.sp,
                  ),
                  onTap: () => Navigator.pop(sheetContext),
                ),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(
                    'Arabic',
                    style: Styles.bodyLg.copyWith(color: AppColors.onSurface),
                  ),
                  onTap: () {
                    Navigator.pop(sheetContext);
                    _showComingSoon(context, 'Arabic');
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
          title: Text('Log out?', style: Styles.titleLg),
          content: Text(
            'You will need to sign in again to access your account.',
            style: Styles.bodyMd,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: Text(
                'Cancel',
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
                'Logout',
                style: Styles.labelLg.copyWith(color: AppColors.error),
              ),
            ),
          ],
        );
      },
    );
  }
}
