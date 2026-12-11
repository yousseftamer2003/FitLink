import 'package:fitlink_user/core/theme/app_colors.dart';
import 'package:fitlink_user/core/theme/styles.dart';
import 'package:fitlink_user/features/coach_workspace/presentation/widgets/coach_workspace_widgets.dart';
import 'package:fitlink_user/features/subscriptions/domain/entities/subscription_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fitlink_user/core/helpers/extensions.dart';
import 'package:fitlink_user/core/localization/labels.dart';

class CoachSubscriptionCard extends StatelessWidget {
  const CoachSubscriptionCard({
    super.key,
    required this.subscription,
    required this.onTap,
  });

  final SubscriptionEntity subscription;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final pending = subscription.status == SubscriptionStatus.pending;
    final typeLabel = subscription.type == SubscriptionType.monthly
        ? context.l10n.scMonthlyCoaching
        : context.l10n.scReadyPlan;
    final clientName = subscription.clientName ?? context.l10n.commonClient;
    final goal = subscription.clientGoal ?? '—';

    return CoachSurfaceCard(
      onTap: onTap,
      padding: EdgeInsets.all(17.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                pending
                    ? context.l10n.cwNewRequest
                    : subscription.status.label(context.l10n),
                style: Styles.labelSm.copyWith(
                  color: pending ? AppColors.primary : AppColors.outline,
                  letterSpacing: 0.6,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(width: 8.w),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: AppColors.secondaryContainer,
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Text(
                  typeLabel,
                  style: Styles.labelSm.copyWith(
                    color: AppColors.onSecondaryContainer,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 8.h),
          Text(subscription.displayTitle(context.l10n), style: Styles.titleLg),
          SizedBox(height: 4.h),
          Text(context.l10n.hubCertLine(clientName, goal ?? ''), style: Styles.bodyMd),
          if (subscription.type == SubscriptionType.monthly &&
              subscription.endsAt != null) ...[
            SizedBox(height: 8.h),
            Text(
              context.l10n.scActiveUntil(subscription.endsAt ?? ''),
              style: Styles.labelSm,
            ),
          ],
          SizedBox(height: 12.h),
          Text(subscription.priceLabel(context.l10n), style: Styles.coachPrice),
        ],
      ),
    );
  }
}
