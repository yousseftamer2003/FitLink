import 'package:fitlink_user/core/theme/app_colors.dart';
import 'package:fitlink_user/core/theme/styles.dart';
import 'package:fitlink_user/features/subscriptions/domain/entities/subscription_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fitlink_user/core/helpers/extensions.dart';
import 'package:fitlink_user/core/localization/labels.dart';

class SubscriptionListTile extends StatelessWidget {
  const SubscriptionListTile({
    super.key,
    required this.subscription,
    this.onTap,
    this.trailing,
  });

  final SubscriptionEntity subscription;
  final VoidCallback? onTap;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final typeLabel = subscription.type == SubscriptionType.monthly
        ? context.l10n.subMonthlyCoaching
        : context.l10n.subReadyPlan;
    final subtitleParts = <String>[
      typeLabel,
      subscription.priceLabel(context.l10n),
      subscription.status.label(context.l10n),
    ];
    if (subscription.type == SubscriptionType.monthly &&
        subscription.endsAt != null) {
      subtitleParts.add(context.l10n.subUntil(subscription.endsAt ?? ''));
    }
    final secondary = subscription.type == SubscriptionType.monthly
        ? (subscription.coachName ?? context.l10n.commonCoach)
        : (subscription.coachName ?? subscription.planTitle ?? context.l10n.commonCoach);

    return ListTile(
      contentPadding: EdgeInsets.zero,
      onTap: onTap,
      title: Text(subscription.displayTitle(context.l10n), style: Styles.titleLg),
      subtitle: Padding(
        padding: EdgeInsets.only(top: 4.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(secondary, style: Styles.bodyMd),
            SizedBox(height: 4.h),
            Text(subtitleParts.join(' · '), style: Styles.labelSm),
          ],
        ),
      ),
      trailing: trailing ??
          Icon(
            Icons.chevron_right_rounded,
            color: AppColors.onSurfaceVariant,
          ),
    );
  }
}
