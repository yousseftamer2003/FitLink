import 'package:fitlink_user/core/helpers/extensions.dart';
import 'package:fitlink_user/core/theme/app_colors.dart';
import 'package:fitlink_user/core/theme/styles.dart';
import 'package:fitlink_user/core/widgets/primary_button.dart';
import 'package:fitlink_user/features/home/presentation/constants/home_assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class NotificationsEmptyState extends StatelessWidget {
  const NotificationsEmptyState({
    super.key,
    required this.message,
    this.actionLabel,
    this.onAction,
  });

  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 48.h),
      child: Column(
        children: [
          Container(
            width: 64.w,
            height: 64.w,
            decoration: BoxDecoration(
              color: AppColors.primaryContainer.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(16.r),
            ),
            alignment: Alignment.center,
            child: SvgPicture.asset(
              HomeAssets.notifications,
              width: 28.w,
              height: 28.w,
            ),
          ),
          SizedBox(height: 16.h),
          Text(
            context.l10n.ntAllCaughtUp,
            textAlign: TextAlign.center,
            style: Styles.titleLg,
          ),
          SizedBox(height: 8.h),
          Text(
            message,
            textAlign: TextAlign.center,
            style: Styles.bodyMd,
          ),
          if (actionLabel != null && onAction != null) ...[
            SizedBox(height: 24.h),
            PrimaryButton(label: actionLabel!, onPressed: onAction!),
          ],
        ],
      ),
    );
  }
}
