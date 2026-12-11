import 'package:fitlink_user/core/helpers/extensions.dart';
import 'package:fitlink_user/core/router/routes.dart';
import 'package:fitlink_user/core/theme/app_colors.dart';
import 'package:fitlink_user/core/theme/styles.dart';
import 'package:fitlink_user/core/widgets/primary_button.dart';
import 'package:fitlink_user/features/coach_workspace/presentation/cubit/coach_workspace_cubit.dart';
import 'package:fitlink_user/features/coach_workspace/presentation/cubit/coach_workspace_state.dart';
import 'package:fitlink_user/features/coach_workspace/presentation/widgets/coach_workspace_widgets.dart';
import 'package:fitlink_user/features/subscriptions/domain/entities/subscription_entity.dart';
import 'package:fitlink_user/features/chat/presentation/chat_thread_args.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:fitlink_user/core/localization/labels.dart';

class CoachSubscriptionDetailScreen extends StatelessWidget {
  const CoachSubscriptionDetailScreen({super.key, required this.subscriptionId});

  final String subscriptionId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: BlocBuilder<CoachWorkspaceCubit, CoachWorkspaceState>(
          builder: (context, state) {
            final subscription = state.subscriptionById(subscriptionId);
            final isLoadingSubscription = subscription == null &&
                (state.isLoading || state.isRefreshing);

            return Column(
              children: [
                Padding(
                  padding: EdgeInsets.fromLTRB(8.w, 8.h, 16.w, 8.h),
                  child: Row(
                    children: [
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.arrow_back_rounded),
                      ),
                      Expanded(
                        child: Text(
                          context.l10n.wsSubDetails,
                          style: Styles.headlineMd,
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: isLoadingSubscription
                      ? const _SubscriptionDetailSkeleton()
                      : subscription == null
                          ? Center(child: Text(context.l10n.wsSubNotFound))
                          : _SubscriptionDetailBody(subscription: subscription),
                ),
                if (isLoadingSubscription)
                  const _SubscriptionActionsSkeleton()
                else if (subscription != null &&
                    subscription.status == SubscriptionStatus.pending)
                  _SubscriptionActions(subscription: subscription),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _SubscriptionDetailBody extends StatelessWidget {
  const _SubscriptionDetailBody({required this.subscription});

  final SubscriptionEntity subscription;

  @override
  Widget build(BuildContext context) {
    final pending = subscription.status == SubscriptionStatus.pending;
    final clientName = subscription.clientName ?? context.l10n.wsSubClientFallback;
    final typeLabel = subscription.type == SubscriptionType.monthly
        ? context.l10n.wsSubMonthlyCoaching
        : context.l10n.wsSubReadyMade;

    return ListView(
      padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 24.h),
      children: [
        CoachSurfaceCard(
          child: Column(
            children: [
              CoachDetailRow(
                icon: Icons.category_outlined,
                label: context.l10n.wsSubType,
                value: typeLabel,
              ),
              SizedBox(height: 16.h),
              CoachDetailRow(
                icon: Icons.fitness_center_rounded,
                label: context.l10n.wsSubOffering,
                value: subscription.displayTitle(context.l10n),
              ),
              SizedBox(height: 16.h),
              CoachDetailRow(
                icon: Icons.payments_outlined,
                label: context.l10n.wsSubPrice,
                value: subscription.priceLabel(context.l10n),
              ),
              SizedBox(height: 16.h),
              CoachDetailRow(
                icon: Icons.person_outline_rounded,
                label: context.l10n.wsSubClient,
                value: clientName,
              ),
            ],
          ),
        ),
        SizedBox(height: 16.h),
        CoachSurfaceCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(context.l10n.wsSubStatus, style: Styles.titleLg),
                  const Spacer(),
                  Text(
                    subscription.status.label(context.l10n),
                    style: Styles.labelSm.copyWith(
                      color: pending
                          ? AppColors.primary
                          : AppColors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
              if (subscription.clientGoal != null) ...[
                SizedBox(height: 8.h),
                Text(
                  context.l10n.wsSubGoal(subscription.clientGoal ?? ''),
                  style: Styles.bodyMd.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
              if (subscription.type == SubscriptionType.monthly) ...[
                SizedBox(height: 8.h),
                Text(
                  pending
                      ? context.l10n.wsSubAcceptMonthly
                      : context.l10n.wsSubMonthlyUntil(subscription.endsAt ?? context.l10n.wsSubTheEndDate),
                  style: Styles.bodyMd,
                ),
              ] else ...[
                SizedBox(height: 8.h),
                Text(
                  pending
                      ? context.l10n.wsSubAcceptPlan
                      : context.l10n.wsSubPlanStatus(
                          subscription.status.label(context.l10n),
                        ),
                  style: Styles.bodyMd,
                ),
              ],
              if (subscription.status == SubscriptionStatus.active) ...[
                SizedBox(height: 16.h),
                PrimaryButton(
                  label: context.l10n.wsSubMessageClient,
                  icon: Icons.chat_bubble_outline_rounded,
                  onPressed: () => context.pushNamed(
                    Routes.chatThread,
                    arguments: ChatThreadArgs(
                      receiverId: subscription.clientId,
                      peerName: clientName,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _SubscriptionActions extends StatelessWidget {
  const _SubscriptionActions({required this.subscription});

  final SubscriptionEntity subscription;

  @override
  Widget build(BuildContext context) {
    final clientName = subscription.clientName ?? context.l10n.wsSubClientFallback;
    return Padding(
      padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 16.h),
      child: Row(
        children: [
          Expanded(
            child: OutlinedButton(
              onPressed: () => _confirmReject(context, clientName),
              style: OutlinedButton.styleFrom(
                minimumSize: Size.fromHeight(56.h),
                side: const BorderSide(color: AppColors.error),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16.r),
                ),
              ),
              child: Text(
                context.l10n.commonReject,
                style: Styles.labelLg.copyWith(
                  color: AppColors.error,
                ),
              ),
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: PrimaryButton(
              label: context.l10n.commonAccept,
              onPressed: () => _confirmAccept(context, clientName),
            ),
          ),
        ],
      ),
    );
  }

  void _confirmAccept(BuildContext context, String clientName) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        final message = subscription.type == SubscriptionType.monthly
            ? context.l10n.wsSubAcceptPrompt(
                clientName,
                subscription.priceLabel(context.l10n),
              )
            : context.l10n.wsSubAssignPrompt(
                subscription.displayTitle(context.l10n),
                clientName,
              );
        return AlertDialog(
          backgroundColor: AppColors.surfaceContainerLowest,
          title: Text(context.l10n.wsSubAcceptTitle, style: Styles.titleLg),
          content: Text(message, style: Styles.bodyMd),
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
                context
                    .read<CoachWorkspaceCubit>()
                    .acceptSubscription(subscription.id);
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(context.l10n.wsSubAcceptedFor(clientName)),
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              },
              child: Text(
                context.l10n.commonAccept,
                style: Styles.labelLg.copyWith(color: AppColors.primary),
              ),
            ),
          ],
        );
      },
    );
  }

  void _confirmReject(BuildContext context, String clientName) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: AppColors.surfaceContainerLowest,
          title: Text(context.l10n.wsSubRejectTitle, style: Styles.titleLg),
          content: Text(
            context.l10n.wsSubRejectWillNot(
              clientName,
              subscription.displayTitle(context.l10n),
            ),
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
                context
                    .read<CoachWorkspaceCubit>()
                    .rejectSubscription(subscription.id);
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(context.l10n.wsSubRejected),
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              },
              child: Text(
                context.l10n.commonReject,
                style: Styles.labelLg.copyWith(color: AppColors.error),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _SubscriptionDetailSkeleton extends StatelessWidget {
  const _SubscriptionDetailSkeleton();

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      child: ListView(
        padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 24.h),
        physics: const NeverScrollableScrollPhysics(),
        children: [
          CoachSurfaceCard(
            child: Column(
              children: [
                CoachDetailRow(
                  icon: Icons.category_outlined,
                  label: context.l10n.wsSubType,
                  value: context.l10n.wsSubMonthlyCoaching,
                ),
                SizedBox(height: 16.h),
                CoachDetailRow(
                  icon: Icons.fitness_center_rounded,
                  label: context.l10n.wsSubOffering,
                  value: context.l10n.wsSubOnlineCoachingPlan,
                ),
                SizedBox(height: 16.h),
                CoachDetailRow(
                  icon: Icons.payments_outlined,
                  label: context.l10n.wsSubPrice,
                  value: '350.00 ${context.l10n.currencyEgp}',
                ),
                SizedBox(height: 16.h),
                CoachDetailRow(
                  icon: Icons.person_outline_rounded,
                  label: context.l10n.wsSubClient,
                  value: context.l10n.commonClient,
                ),
              ],
            ),
          ),
          SizedBox(height: 16.h),
          CoachSurfaceCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(context.l10n.wsSubStatus, style: Styles.titleLg),
                    const Spacer(),
                    Text(
                      context.l10n.statusPending,
                      style: Styles.labelSm,
                    ),
                  ],
                ),
                SizedBox(height: 8.h),
                Text(
                  context.l10n.wsSubAcceptMonthly,
                  style: Styles.bodyMd,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SubscriptionActionsSkeleton extends StatelessWidget {
  const _SubscriptionActionsSkeleton();

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      child: Padding(
        padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 16.h),
        child: Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  minimumSize: Size.fromHeight(56.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16.r),
                  ),
                ),
                child: Text(context.l10n.commonReject, style: Styles.labelLg),
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: PrimaryButton(
                label: context.l10n.commonAccept,
                onPressed: () {},
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CoachDetailRow extends StatelessWidget {
  const CoachDetailRow({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: AppColors.primary, size: 22.sp),
        SizedBox(width: 12.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: Styles.labelSm.copyWith(letterSpacing: 0.6),
              ),
              Text(value, style: Styles.titleLg),
            ],
          ),
        ),
      ],
    );
  }
}
