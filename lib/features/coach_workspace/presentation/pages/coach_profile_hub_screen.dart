import 'package:fitlink_user/core/helpers/extensions.dart';
import 'package:fitlink_user/core/router/routes.dart';
import 'package:fitlink_user/core/theme/app_colors.dart';
import 'package:fitlink_user/core/localization/app_locale.dart';
import 'package:fitlink_user/core/theme/styles.dart';
import 'package:fitlink_user/core/widgets/share_profile_link_button.dart';
import 'package:fitlink_user/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:fitlink_user/features/coach_workspace/presentation/cubit/coach_workspace_cubit.dart';
import 'package:fitlink_user/features/coach_workspace/presentation/cubit/coach_workspace_state.dart';
import 'package:fitlink_user/features/coach_workspace/presentation/widgets/coach_workspace_widgets.dart';
import 'package:fitlink_user/features/notifications/presentation/cubit/notifications_cubit.dart';
import 'package:fitlink_user/features/notifications/presentation/cubit/notifications_state.dart';
import 'package:fitlink_user/features/profile/presentation/constants/profile_assets.dart';
import 'package:fitlink_user/features/profile/presentation/widgets/profile_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fitlink_user/core/localization/specialization_names.dart';

class CoachProfileHubScreen extends StatelessWidget {
  const CoachProfileHubScreen({super.key});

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
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: SafeArea(
          child: BlocBuilder<CoachWorkspaceCubit, CoachWorkspaceState>(
            builder: (context, state) {
              final profile = state.profile;
              return CustomScrollView(
                slivers: [
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 16.h),
                      child: Text(context.l10n.hubTitle, style: Styles.brandLabel),
                    ),
                  ),
                  SliverPadding(
                    padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 24.h),
                    sliver: SliverList(
                      delegate: SliverChildListDelegate([
                        CoachSurfaceCard(
                          child: Column(
                            children: [
                              Container(
                                width: 96.w,
                                height: 96.w,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: AppColors.primaryContainer,
                                    width: 4,
                                  ),
                                  color: AppColors.surfaceContainerHigh,
                                ),
                                child: Icon(
                                  Icons.sports_rounded,
                                  size: 40.sp,
                                  color: AppColors.onSurfaceVariant,
                                ),
                              ),
                              SizedBox(height: 16.h),
                              Text(profile.name, style: Styles.headlineMd),
                              SizedBox(height: 4.h),
                              Text(
                                context.l10n.hubYearsSpecializations(
                    profile.yearsOfExperience,
                    context.specializationLabels(profile.specializations).join(' · '),
                  ),
                                textAlign: TextAlign.center,
                                style: Styles.bodyMd,
                              ),
                              SizedBox(height: 8.h),
                              Text(
                                profile.bio,
                                textAlign: TextAlign.center,
                                style: Styles.bodyMd,
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 16.h),
                        Row(
                          children: [
                            Expanded(
                              child: _PriceChip(
                                label: context.l10n.hubHourly,
                                value:
                                    '${profile.hourlyPrice.toStringAsFixed(0)} ${context.l10n.currencyEgp}',
                              ),
                            ),
                            SizedBox(width: 12.w),
                            Expanded(
                              child: _PriceChip(
                                label: context.l10n.hubMonthly,
                                value:
                                    '${profile.monthlyPrice.toStringAsFixed(0)} ${context.l10n.currencyEgp}',
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 12.h),
                        Wrap(
                          spacing: 8.w,
                          runSpacing: 8.h,
                          children: [
                            _AvailabilityChip(
                              label: context.l10n.hubOnline,
                              enabled: profile.availableOnline,
                            ),
                            _AvailabilityChip(
                              label: context.l10n.hubInPerson,
                              enabled: profile.availableInPerson,
                            ),
                            Chip(
                              label: Text(
                                profile.availabilityDays,
                                style: Styles.labelSm,
                              ),
                              backgroundColor: AppColors.surfaceContainerHigh,
                              side: BorderSide.none,
                            ),
                          ],
                        ),
                        SizedBox(height: 16.h),
                        ShareProfileLinkButton(publicUrl: profile.publicUrl),
                        SizedBox(height: 24.h),
                        CoachSurfaceCard(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(context.l10n.hubCertificates, style: Styles.titleLg),
                              SizedBox(height: 12.h),
                              ...profile.certificates.map(
                                (cert) => Padding(
                                  padding: EdgeInsets.only(bottom: 8.h),
                                  child: Row(
                                    children: [
                                      Icon(
                                        Icons.verified_rounded,
                                        color: AppColors.primary,
                                        size: 20.sp,
                                      ),
                                      SizedBox(width: 8.w),
                                      Expanded(
                                        child: Text(
                                          context.l10n.hubCertLine(cert.title, cert.issuer),
                                          style: Styles.bodyMd.copyWith(
                                            color: AppColors.onSurface,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 24.h),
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
                              label: context.l10n.hubEditPublicProfile,
                              showDivider: false,
                              onTap: () =>
                                  context.pushNamed(Routes.coachEditProfile),
                            ),
                            ProfileMenuTile(
                              iconPath: ProfileAssets.menuSubscription,
                              label: context.l10n.hubSpecializations,
                              onTap: () =>
                                  context.pushNamed(Routes.coachEditProfile),
                            ),
                            ProfileMenuTile(
                              icon: Icons.chat_bubble_outline_rounded,
                              label: context.l10n.commonMessages,
                              onTap: () => context.pushNamed(Routes.conversations),
                            ),
                            BlocBuilder<NotificationsCubit, NotificationsState>(
                              builder: (context, notifState) {
                                return ProfileMenuTile(
                                  iconPath: ProfileAssets.menuNotifications,
                                  label: context.l10n.commonNotifications,
                                  showUnreadDot: notifState.hasUnread,
                                  onTap: () => context.openNotifications(),
                                );
                              },
                            ),
                            ProfileMenuTile(
                              iconPath: ProfileAssets.menuSupport,
                              label: context.l10n.profileDeleteAccount,
                              onTap: () => _confirmDeleteAccount(context),
                            ),
                          ],
                        ),
                        SizedBox(height: 32.h),
                        ProfileLogoutButton(
                          onPressed: () => _confirmLogout(context),
                        ),
                      ]),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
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
            context.l10n.profileLogoutCoachBody,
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

  void _confirmDeleteAccount(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: AppColors.surfaceContainerLowest,
          title: Text(context.l10n.profileDeleteCoachTitle, style: Styles.titleLg),
          content: Text(
            'This permanently deletes your profile, certificates, plans, and tokens. API wiring comes later — this is a confirmation only.',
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
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(context.l10n.profileDeleteCoachBody),
                    behavior: SnackBarBehavior.floating,
                  ),
                );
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
}

class _PriceChip extends StatelessWidget {
  const _PriceChip({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return CoachSurfaceCard(
      padding: EdgeInsets.all(16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: Styles.labelSm),
          Text(value, style: Styles.headlineMd),
        ],
      ),
    );
  }
}

class _AvailabilityChip extends StatelessWidget {
  const _AvailabilityChip({required this.label, required this.enabled});

  final String label;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return Chip(
      avatar: Icon(
        enabled ? Icons.check_circle_rounded : Icons.cancel_outlined,
        size: 18.sp,
        color: enabled ? AppColors.primary : AppColors.outline,
      ),
      label: Text(label, style: Styles.labelSm.copyWith(color: AppColors.onSurface)),
      backgroundColor: AppColors.surfaceContainerHigh,
      side: BorderSide.none,
    );
  }
}
