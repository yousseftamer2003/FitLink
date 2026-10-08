import 'package:fitlink_user/core/theme/app_colors.dart';
import 'package:fitlink_user/core/theme/styles.dart';
import 'package:fitlink_user/features/subscriptions/domain/entities/subscription_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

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
        ? 'Monthly coaching'
        : 'Ready plan';
    final subtitleParts = <String>[
      typeLabel,
      subscription.priceLabel,
      subscription.status.name,
    ];
    if (subscription.type == SubscriptionType.monthly &&
        subscription.endsAt != null) {
      subtitleParts.add('until ${subscription.endsAt}');
    }
    final secondary = subscription.type == SubscriptionType.monthly
        ? (subscription.coachName ?? 'Coach')
        : (subscription.coachName ?? subscription.planTitle ?? 'Coach');

    return ListTile(
      contentPadding: EdgeInsets.zero,
      onTap: onTap,
      title: Text(subscription.displayTitle, style: Styles.titleLg),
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
