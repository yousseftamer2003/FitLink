import 'package:fitlink_user/core/widgets/app_chip.dart';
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
    this.onBand = false,
  });

  final NotificationFilter selected;
  final ValueChanged<NotificationFilter> onSelected;

  /// True when the row sits on the deep green band.
  final bool onBand;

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
          return Padding(
            padding: EdgeInsets.only(right: 8.w),
            child: AppChip(
              label: option.$2,
              selected: option.$1 == selected,
              onTap: () => onSelected(option.$1),
              onBand: onBand,
            ),
          );
        }).toList(),
      ),
    );
  }
}
