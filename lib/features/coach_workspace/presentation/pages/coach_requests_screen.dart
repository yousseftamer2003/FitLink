import 'package:fitlink_user/core/helpers/extensions.dart';
import 'package:fitlink_user/core/router/routes.dart';
import 'package:fitlink_user/core/theme/app_colors.dart';
import 'package:fitlink_user/core/theme/styles.dart';
import 'package:fitlink_user/features/coach_workspace/presentation/cubit/coach_workspace_cubit.dart';
import 'package:fitlink_user/features/coach_workspace/presentation/cubit/coach_workspace_state.dart';
import 'package:fitlink_user/features/coach_workspace/presentation/widgets/coach_subscription_card.dart';
import 'package:fitlink_user/features/coach_workspace/presentation/widgets/coach_workspace_widgets.dart';
import 'package:fitlink_user/features/subscriptions/domain/entities/subscription_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fitlink_user/l10n/generated/app_localizations.dart';

enum _SubscriptionListTab { pending, active, all }

class CoachRequestsScreen extends StatefulWidget {
  const CoachRequestsScreen({super.key, this.showBackButton = false});

  final bool showBackButton;

  @override
  State<CoachRequestsScreen> createState() => _CoachRequestsScreenState();
}

class _CoachRequestsScreenState extends State<CoachRequestsScreen> {
  _SubscriptionListTab _tab = _SubscriptionListTab.pending;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: BlocBuilder<CoachWorkspaceCubit, CoachWorkspaceState>(
          builder: (context, state) {
            final items = _itemsFor(state);
            final pendingCount = state.pendingRequestCount;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.fromLTRB(8.w, 8.h, 8.w, 8.h),
                  child: Row(
                    children: [
                      if (widget.showBackButton)
                        IconButton(
                          onPressed: context.pop,
                          icon: const Icon(Icons.arrow_back_rounded),
                        )
                      else
                        SizedBox(width: 8.w),
                      Expanded(
                        child: Text(
                          context.l10n.plansSubscriptions,
                          style: Styles.headlineMd,
                        ),
                      ),
                      TextButton(
                        onPressed: () => setState(
                          () => _tab = _SubscriptionListTab.all,
                        ),
                        child: Text(
                          context.l10n.commonViewAll,
                          style: Styles.labelLg.copyWith(
                            color: _tab == _SubscriptionListTab.all
                                ? AppColors.primary
                                : AppColors.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: Row(
                    children: [
                      Expanded(
                        child: _SubscriptionTab(
                          label: context.l10n.statusPending,
                          selected: _tab == _SubscriptionListTab.pending,
                          badge: pendingCount,
                          onTap: () => setState(
                            () => _tab = _SubscriptionListTab.pending,
                          ),
                        ),
                      ),
                      SizedBox(width: 8.w),
                      Expanded(
                        child: _SubscriptionTab(
                          label: context.l10n.plansActive,
                          selected: _tab == _SubscriptionListTab.active,
                          onTap: () => setState(
                            () => _tab = _SubscriptionListTab.active,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 16.h),
                Expanded(
                  child: RefreshIndicator(
                    color: AppColors.primary,
                    onRefresh: context.read<CoachWorkspaceCubit>().refresh,
                    child: items.isEmpty
                        ? ListView(
                            physics: const AlwaysScrollableScrollPhysics(),
                            children: [
                              CoachEmptyState(
                                icon: Icons.inbox_outlined,
                                title: _emptyTitle(context.l10n),
                                message: _emptyMessage(context.l10n),
                              ),
                            ],
                          )
                        : ListView.separated(
                            physics: const AlwaysScrollableScrollPhysics(),
                            padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 24.h),
                            itemCount: items.length,
                            separatorBuilder: (_, __) => SizedBox(height: 12.h),
                            itemBuilder: (context, index) {
                              final subscription = items[index];
                              return CoachSubscriptionCard(
                                subscription: subscription,
                                onTap: () => context.pushNamed(
                                  Routes.coachSubscriptionDetail,
                                  arguments: subscription.id,
                                ),
                              );
                            },
                          ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  List<SubscriptionEntity> _itemsFor(CoachWorkspaceState state) {
    switch (_tab) {
      case _SubscriptionListTab.pending:
        return state.pendingSubscriptions;
      case _SubscriptionListTab.active:
        return state.subscriptions
            .where((item) => item.status == SubscriptionStatus.active)
            .toList();
      case _SubscriptionListTab.all:
        return state.subscriptions;
    }
  }

  String _emptyTitle(AppLocalizations l10n) {
    switch (_tab) {
      case _SubscriptionListTab.pending:
        return l10n.crqNoPending;
      case _SubscriptionListTab.active:
        return l10n.crqNoActive;
      case _SubscriptionListTab.all:
        return l10n.crqNoSubs;
    }
  }

  String _emptyMessage(AppLocalizations l10n) {
    switch (_tab) {
      case _SubscriptionListTab.pending:
        return l10n.crqNewHere;
      case _SubscriptionListTab.active:
        return l10n.crqAcceptedHere;
      case _SubscriptionListTab.all:
        return l10n.crqHistoryHere;
    }
  }
}

class _SubscriptionTab extends StatelessWidget {
  const _SubscriptionTab({
    required this.label,
    required this.selected,
    required this.onTap,
    this.badge = 0,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final int badge;

  @override
  Widget build(BuildContext context) {
    final foreground = selected ? AppColors.onPrimary : AppColors.onSurfaceVariant;
    final badgeColor = selected ? AppColors.onPrimary : AppColors.tertiary;
    final badgeTextColor =
        selected ? AppColors.primary : AppColors.onTertiary;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(999.r),
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: 48.h),
          child: Ink(
            decoration: BoxDecoration(
              color: selected ? AppColors.primary : AppColors.surfaceContainerHigh,
              borderRadius: BorderRadius.circular(999.r),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  label,
                  style: Styles.labelLg.copyWith(color: foreground),
                ),
                if (badge > 0) ...[
                  SizedBox(width: 8.w),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 7.w, vertical: 2.h),
                    decoration: BoxDecoration(
                      color: badgeColor,
                      borderRadius: BorderRadius.circular(999.r),
                    ),
                    child: Text(
                      badge > 99 ? '99+' : '$badge',
                      style: Styles.labelSm.copyWith(
                        color: badgeTextColor,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
