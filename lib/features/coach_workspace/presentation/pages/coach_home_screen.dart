import 'package:fitlink_user/core/helpers/extensions.dart';
import 'package:fitlink_user/core/router/routes.dart';
import 'package:fitlink_user/core/theme/app_colors.dart';
import 'package:fitlink_user/core/theme/styles.dart';
import 'package:fitlink_user/features/coach_workspace/presentation/cubit/coach_workspace_cubit.dart';
import 'package:fitlink_user/features/coach_workspace/presentation/cubit/coach_workspace_state.dart';
import 'package:fitlink_user/features/coach_workspace/presentation/widgets/coach_workspace_widgets.dart';
import 'package:fitlink_user/features/home/presentation/constants/home_assets.dart';
import 'package:fitlink_user/features/notifications/presentation/cubit/notifications_cubit.dart';
import 'package:fitlink_user/features/notifications/presentation/cubit/notifications_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CoachHomeScreen extends StatelessWidget {
  const CoachHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: BlocBuilder<CoachWorkspaceCubit, CoachWorkspaceState>(
          builder: (context, state) {
            final firstName = state.profile.name.split(' ').first;
            return RefreshIndicator(
              color: AppColors.primary,
              onRefresh: context.read<CoachWorkspaceCubit>().refresh,
              child: CustomScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                slivers: [
                  SliverToBoxAdapter(child: _CoachHomeHeader(name: firstName)),
                  SliverPadding(
                    padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 24.h),
                    sliver: SliverList(
                      delegate: SliverChildListDelegate([
                        Text(
                          context.l10n.chSubtitle,
                          style: Styles.bodyMd,
                        ),
                        SizedBox(height: 24.h),
                        if (state.pendingRequestCount > 0) ...[
                          CoachSurfaceCard(
                            color: AppColors.primaryContainer,
                            borderColor: AppColors.inversePrimary
                                .withValues(alpha: 0.35),
                            onTap: () => context.pushNamed(Routes.coachRequests),
                            padding: EdgeInsets.all(18.w),
                            child: Row(
                              children: [
                                Container(
                                  width: 48.w,
                                  height: 48.w,
                                  decoration: BoxDecoration(
                                    color: AppColors.primary.withValues(
                                      alpha: 0.12,
                                    ),
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    Icons.person_add_alt_1_rounded,
                                    color: AppColors.onPrimaryContainer,
                                    size: 22.sp,
                                  ),
                                ),
                                SizedBox(width: 16.w),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        context.l10n.chPendingRequests(
                                          state.pendingRequestCount,
                                          state.pendingRequestCount == 1
                                              ? context.l10n.chSubscriptionOne
                                              : context.l10n.chSubscriptionMany,
                                        ),
                                        style: Styles.titleLg.copyWith(
                                          color: AppColors.onPrimaryContainer,
                                        ),
                                      ),
                                      Text(
                                        context.l10n.chEarningsSubtitle,
                                        style: Styles.labelLg.copyWith(
                                          color: AppColors.onPrimaryContainer,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Icon(
                                  Icons.chevron_right_rounded,
                                  color: AppColors.onPrimaryContainer,
                                  size: 22.sp,
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 16.h),
                        ],
                        CoachStatTile(
                          icon: Icons.fitness_center_rounded,
                          label: context.l10n.chActivePlans,
                          value: '${state.activePlanCount}',
                          onTap: () => context.pushNamed(Routes.coachPlans),
                        ),
                        SizedBox(height: 12.h),
                        CoachStatTile(
                          icon: Icons.inbox_rounded,
                          label: context.l10n.chPendingSubscriptions,
                          value: '${state.pendingRequestCount}',
                          iconColor: AppColors.tertiary,
                          onTap: () => context.pushNamed(Routes.coachRequests),
                        ),
                        SizedBox(height: 12.h),
                        CoachStatTile(
                          icon: Icons.groups_rounded,
                          label: context.l10n.chActiveClients,
                          value: '${state.activeClientCount}',
                          onTap: () => context.pushNamed(Routes.coachClients),
                        ),
                        SizedBox(height: 32.h),
                        CoachSectionHeader(title: context.l10n.chQuickActions),
                        SizedBox(height: 16.h),
                        Row(
                          children: [
                            Expanded(
                              child: _QuickAction(
                                icon: Icons.add_rounded,
                                label: context.l10n.chCreatePlan,
                                filled: true,
                                onTap: () => context.pushNamed(
                                  Routes.coachPlanEditor,
                                ),
                              ),
                            ),
                            SizedBox(width: 8.w),
                            Expanded(
                              child: _QuickAction(
                                icon: Icons.inbox_outlined,
                                label: context.l10n.chRequests,
                                onTap: () =>
                                    context.pushNamed(Routes.coachRequests),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 8.h),
                        Row(
                          children: [
                            Expanded(
                              child: _QuickAction(
                                icon: Icons.people_outline_rounded,
                                label: context.l10n.chClients,
                                onTap: () =>
                                    context.pushNamed(Routes.coachClients),
                              ),
                            ),
                            SizedBox(width: 8.w),
                            Expanded(
                              child: _QuickAction(
                                icon: Icons.edit_outlined,
                                label: context.l10n.chEditProfile,
                                onTap: () => context.pushNamed(
                                  Routes.coachEditProfile,
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 32.h),
                        CoachSectionHeader(
                          title: context.l10n.chLatestRequests,
                          actionLabel: context.l10n.commonViewAll,
                          onAction: () =>
                              context.pushNamed(Routes.coachRequests),
                        ),
                        SizedBox(height: 12.h),
                        if (state.visibleRequests.isEmpty)
                          Text(
                            context.l10n.chNoPendingRequests,
                            style: Styles.bodyMd,
                          )
                        else
                          ...state.visibleRequests.take(2).map(
                                (request) => Padding(
                                  padding: EdgeInsets.only(bottom: 12.h),
                                  child: CoachRequestCard(
                                    request: request,
                                    onTap: () => context.pushNamed(
                                      Routes.coachRequestDetail,
                                      arguments: request.id,
                                    ),
                                  ),
                                ),
                              ),
                      ]),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class _CoachHomeHeader extends StatelessWidget {
  const _CoachHomeHeader({required this.name});

  final String name;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 16.h),
      child: Row(
        children: [
          Container(
            width: 40.w,
            height: 40.w,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.primary, width: 2),
              color: AppColors.surfaceContainerHigh,
            ),
            child: Icon(
              Icons.sports_rounded,
              color: AppColors.onSurfaceVariant,
              size: 22.sp,
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('FitLink', style: Styles.brandLabel.copyWith(fontSize: 16.sp, height: 24 / 16)),
                Text(
                  context.l10n.chHelloCoach(name),
                  style: Styles.homeUserName,
                ),
              ],
            ),
          ),
          BlocBuilder<NotificationsCubit, NotificationsState>(
            builder: (context, state) {
              final unread = state.unreadCount;
              return Semantics(
                button: true,
                label: unread > 0
                    ? context.l10n.chNotificationsUnread(unread)
                    : context.l10n.commonNotifications,
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: () => context.openNotifications(),
                    borderRadius: BorderRadius.circular(999.r),
                    child: SizedBox(
                      width: 48.w,
                      height: 48.w,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          SvgPicture.asset(
                            HomeAssets.notifications,
                            width: 22.w,
                            height: 22.w,
                          ),
                          if (unread > 0)
                            Positioned(
                              top: 10.h,
                              right: 10.w,
                              child: Container(
                                width: 8.w,
                                height: 8.w,
                                decoration: const BoxDecoration(
                                  color: AppColors.tertiaryContainer,
                                  shape: BoxShape.circle,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _QuickAction extends StatelessWidget {
  const _QuickAction({
    required this.icon,
    required this.label,
    required this.onTap,
    this.filled = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool filled;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20.r),
        child: Ink(
          height: 114.h,
          decoration: BoxDecoration(
            color: filled ? AppColors.primary : AppColors.surfaceContainerLowest,
            borderRadius: BorderRadius.circular(20.r),
            border: filled
                ? null
                : Border.all(color: AppColors.outlineVariant),
            boxShadow: filled
                ? [
                    BoxShadow(
                      color: AppColors.primary.withValues(alpha: 0.25),
                      blurRadius: 16,
                      offset: const Offset(0, 8),
                    ),
                  ]
                : const [],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                color: filled ? AppColors.onPrimary : AppColors.onSurface,
                size: 26.sp,
              ),
              SizedBox(height: 8.h),
              Text(
                label,
                style: Styles.bodyMd.copyWith(
                  color: filled ? AppColors.onPrimary : AppColors.onSurface,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
