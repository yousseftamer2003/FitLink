import 'package:fitlink_user/core/theme/app_colors.dart';
import 'package:fitlink_user/core/theme/styles.dart';
import 'package:fitlink_user/core/widgets/primary_button.dart';
import 'package:fitlink_user/features/coach_workspace/presentation/cubit/coach_workspace_cubit.dart';
import 'package:fitlink_user/features/coach_workspace/presentation/cubit/coach_workspace_state.dart';
import 'package:fitlink_user/features/coach_workspace/presentation/widgets/coach_workspace_widgets.dart';
import 'package:fitlink_user/features/subscriptions/domain/entities/subscription_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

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
            if (subscription == null) {
              return const Center(child: Text('Subscription not found'));
            }

            final pending = subscription.status == SubscriptionStatus.pending;
            final clientName = subscription.clientName ?? 'Client';
            final typeLabel = subscription.type == SubscriptionType.monthly
                ? 'Monthly online coaching'
                : 'Ready-made plan';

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
                          'Subscription details',
                          style: Styles.headlineMd,
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: ListView(
                    padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 24.h),
                    children: [
                      CoachSurfaceCard(
                        child: Column(
                          children: [
                            CoachDetailRow(
                              icon: Icons.category_outlined,
                              label: 'TYPE',
                              value: typeLabel,
                            ),
                            SizedBox(height: 16.h),
                            CoachDetailRow(
                              icon: Icons.fitness_center_rounded,
                              label: 'OFFERING',
                              value: subscription.displayTitle,
                            ),
                            SizedBox(height: 16.h),
                            CoachDetailRow(
                              icon: Icons.payments_outlined,
                              label: 'PRICE',
                              value: subscription.priceLabel,
                            ),
                            SizedBox(height: 16.h),
                            CoachDetailRow(
                              icon: Icons.person_outline_rounded,
                              label: 'CLIENT',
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
                                Text('Status', style: Styles.titleLg),
                                const Spacer(),
                                Text(
                                  subscription.status.name,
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
                                'Goal: ${subscription.clientGoal}',
                                style: Styles.bodyMd.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                            if (subscription.type == SubscriptionType.monthly) ...[
                              SizedBox(height: 8.h),
                              Text(
                                pending
                                    ? 'Accept to start one month of online coaching at the saved price.'
                                    : 'Monthly coaching runs until ${subscription.endsAt ?? 'the end date'}.',
                                style: Styles.bodyMd,
                              ),
                            ] else ...[
                              SizedBox(height: 8.h),
                              Text(
                                pending
                                    ? 'Accept to assign this plan and unlock meals and exercises for the client.'
                                    : 'This plan subscription is ${subscription.status.name}.',
                                style: Styles.bodyMd,
                              ),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                if (pending)
                  Padding(
                    padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 16.h),
                    child: Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () =>
                                _confirmReject(context, subscription, clientName),
                            style: OutlinedButton.styleFrom(
                              minimumSize: Size.fromHeight(56.h),
                              side: const BorderSide(color: AppColors.error),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16.r),
                              ),
                            ),
                            child: Text(
                              'Reject',
                              style: Styles.labelLg.copyWith(
                                color: AppColors.error,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 12.w),
                        Expanded(
                          child: PrimaryButton(
                            label: 'Accept',
                            onPressed: () =>
                                _confirmAccept(context, subscription, clientName),
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }

  void _confirmAccept(
    BuildContext context,
    SubscriptionEntity subscription,
    String clientName,
  ) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        final message = subscription.type == SubscriptionType.monthly
            ? 'Start one month of online coaching with $clientName at ${subscription.priceLabel}?'
            : 'Assign ${subscription.displayTitle} to $clientName? This cancels their previous active plan.';
        return AlertDialog(
          backgroundColor: AppColors.surfaceContainerLowest,
          title: Text('Accept subscription?', style: Styles.titleLg),
          content: Text(message, style: Styles.bodyMd),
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
                context
                    .read<CoachWorkspaceCubit>()
                    .acceptSubscription(subscription.id);
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Accepted for $clientName'),
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              },
              child: Text(
                'Accept',
                style: Styles.labelLg.copyWith(color: AppColors.primary),
              ),
            ),
          ],
        );
      },
    );
  }

  void _confirmReject(
    BuildContext context,
    SubscriptionEntity subscription,
    String clientName,
  ) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: AppColors.surfaceContainerLowest,
          title: Text('Reject subscription?', style: Styles.titleLg),
          content: Text(
            '$clientName will not receive ${subscription.displayTitle}.',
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
                context
                    .read<CoachWorkspaceCubit>()
                    .rejectSubscription(subscription.id);
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Subscription rejected'),
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              },
              child: Text(
                'Reject',
                style: Styles.labelLg.copyWith(color: AppColors.error),
              ),
            ),
          ],
        );
      },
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
