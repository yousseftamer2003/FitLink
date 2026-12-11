import 'package:fitlink_user/core/theme/app_colors.dart';
import 'package:fitlink_user/core/theme/styles.dart';
import 'package:fitlink_user/features/notifications/domain/models/app_notification.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fitlink_user/core/helpers/extensions.dart';
import 'package:fitlink_user/l10n/generated/app_localizations.dart';

class NotificationFilterChips extends StatelessWidget {
  const NotificationFilterChips({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  final NotificationFilter selected;
  final ValueChanged<NotificationFilter> onSelected;

  List<(NotificationFilter, String)> _options(AppLocalizations l10n) => [
        (NotificationFilter.all, l10n.nfcAll),
        (NotificationFilter.message, l10n.nfcMessages),
        (NotificationFilter.reminder, l10n.nfcReminders),
        (NotificationFilter.announcement, l10n.nfcAnnouncements),
      ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: _options(context.l10n).map((option) {
          final isSelected = option.$1 == selected;
          return Padding(
            padding: EdgeInsets.only(right: 8.w),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () => onSelected(option.$1),
                borderRadius: BorderRadius.circular(999.r),
                child: Semantics(
                  button: true,
                  selected: isSelected,
                  label: option.$2,
                  child: ConstrainedBox(
                    constraints: BoxConstraints(minHeight: 48.h),
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 16.w,
                        vertical: 8.h,
                      ),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: isSelected
                            ? AppColors.primaryContainer
                            : AppColors.surfaceVariant,
                        borderRadius: BorderRadius.circular(999.r),
                      ),
                      child: Text(
                        option.$2,
                        style: Styles.bodyMd.copyWith(
                          color: isSelected
                              ? AppColors.onPrimaryContainer
                              : AppColors.onSurfaceVariant,
                          fontWeight:
                              isSelected ? FontWeight.w600 : FontWeight.w400,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
