import 'package:fitlink_user/core/theme/app_colors.dart';
import 'package:fitlink_user/core/theme/styles.dart';
import 'package:fitlink_user/features/auth/presentation/ui/widgets/auth_icon.dart';
import 'package:fitlink_user/features/home/presentation/constants/home_assets.dart';
import 'package:fitlink_user/features/notifications/domain/models/app_notification.dart';
import 'package:fitlink_user/features/profile/presentation/constants/profile_assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fitlink_user/core/helpers/extensions.dart';
import 'package:fitlink_user/l10n/generated/app_localizations.dart';

class NotificationTile extends StatelessWidget {
  const NotificationTile({
    super.key,
    required this.notification,
    required this.onTap,
  });

  final AppNotification notification;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final visual = _visualFor(notification.type, l10n);
    final unread = !notification.isRead;

    return Semantics(
      button: true,
      label: _semanticLabelFor(context.l10n),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12.r),
          child: Ink(
            decoration: BoxDecoration(
              color: unread
                  ? AppColors.primaryContainer.withValues(alpha: 0.1)
                  : AppColors.surfaceContainerLowest,
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(
                color: unread
                    ? AppColors.primary.withValues(alpha: 0.2)
                    : AppColors.outlineVariant,
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.onSurface.withValues(alpha: 0.05),
                  blurRadius: 6,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Padding(
              padding: EdgeInsets.all(16.w),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 40.w,
                    height: 40.w,
                    decoration: BoxDecoration(
                      color: visual.background,
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    alignment: Alignment.center,
                    child: visual.icon,
                  ),
                  SizedBox(width: 16.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                visual.categoryLabel,
                                style: Styles.labelSm.copyWith(
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 0.7,
                                ),
                              ),
                            ),
                            Text(
                              formatNotificationTime(
                                notification.createdAt,
                                context.l10n,
                              ),
                              style: Styles.labelSm,
                            ),
                          ],
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          notification.title,
                          style: Styles.titleLg.copyWith(fontSize: 16.sp),
                        ),
                        SizedBox(height: 4.h),
                        Text(notification.body, style: Styles.bodyMd),
                        SizedBox(height: 8.h),
                        Row(
                          children: [
                            if (unread)
                              Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 8.w,
                                  vertical: 2.h,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.tertiaryContainer,
                                  borderRadius: BorderRadius.circular(4.r),
                                ),
                                child: Text(
                                  context.l10n.ntNew,
                                  style: Styles.offerBadge,
                                ),
                              ),
                            if (unread) SizedBox(width: 8.w),
                            if (notification.actionLabel != null)
                              Text(
                                notification.actionLabel!,
                                style: Styles.sectionAction,
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  if (unread) ...[
                    SizedBox(width: 8.w),
                    Container(
                      width: 12.w,
                      height: 12.w,
                      margin: EdgeInsets.only(top: 4.h),
                      decoration: const BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  String _semanticLabelFor(AppLocalizations l10n) {
    final status = notification.isRead ? l10n.ntRead : l10n.ntUnread;
    return [
      status,
      notification.title,
      notification.body,
      formatNotificationTime(notification.createdAt, l10n),
      if (notification.actionLabel != null) notification.actionLabel!,
    ].join('. ');
  }

  _NotificationVisual _visualFor(NotificationType type, AppLocalizations l10n) {
    switch (type) {
      case NotificationType.booking:
        return _NotificationVisual(
          categoryLabel: l10n.ntBookingTag,
          background: AppColors.primaryContainer.withValues(alpha: 0.2),
          icon: Icon(
            Icons.event_available_rounded,
            size: 20.sp,
            color: AppColors.primary,
          ),
        );
      case NotificationType.message:
        return _NotificationVisual(
          categoryLabel: l10n.ntMessagesTag,
          background: AppColors.primaryContainer.withValues(alpha: 0.2),
          icon: Icon(
            Icons.chat_bubble_rounded,
            size: 18.sp,
            color: AppColors.primary,
          ),
        );
      case NotificationType.payment:
        return _NotificationVisual(
          categoryLabel: l10n.ntPaymentTag,
          background: AppColors.secondaryContainer.withValues(alpha: 0.5),
          icon: AuthIcon(
            assetPath: ProfileAssets.menuWallet,
            width: 18.w,
            height: 18.w,
            color: AppColors.secondary,
          ),
        );
      case NotificationType.system:
        return _NotificationVisual(
          categoryLabel: l10n.ntFitlinkTag,
          background: AppColors.surfaceContainerHigh,
          icon: SvgPicture.asset(
            HomeAssets.notifications,
            width: 18.w,
            height: 18.w,
          ),
        );
    }
  }
}

class _NotificationVisual {
  const _NotificationVisual({
    required this.categoryLabel,
    required this.background,
    required this.icon,
  });

  final String categoryLabel;
  final Color background;
  final Widget icon;
}

String formatNotificationTime(DateTime createdAt, AppLocalizations l10n) {
  final now = DateTime.now();
  final diff = now.difference(createdAt);
  if (diff.inMinutes < 1) return l10n.ntJustNow;
  if (diff.inMinutes < 60) return l10n.ntMinutesAgo(diff.inMinutes);
  if (diff.inHours < 24 && now.day == createdAt.day) {
    return l10n.ntHoursAgo(diff.inHours);
  }
  if (diff.inDays == 1 ||
      (now.day - createdAt.day == 1 && diff.inHours < 48)) {
    return l10n.ntYesterday;
  }
  return l10n.ntDaysAgo(diff.inDays);
}
