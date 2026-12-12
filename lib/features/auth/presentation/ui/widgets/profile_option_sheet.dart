import 'package:fitlink_user/core/theme/app_colors.dart';
import 'package:fitlink_user/core/theme/styles.dart';
import 'package:fitlink_user/features/auth/presentation/constants/profile_options.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Opens the bottom sheet that picks one profile option, and returns the
/// chosen value (the API value, not the label) or null when dismissed.
Future<String?> showProfileOptionSheet({
  required BuildContext context,
  required String title,
  required List<ProfileOption> options,
  required String? selectedValue,
}) {
  return showModalBottomSheet<String>(
    context: context,
    backgroundColor: AppColors.surfaceContainerLowest,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
    ),
    builder: (context) {
      return SafeArea(
        child: Padding(
          padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 8.h),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: Styles.titleLg),
              SizedBox(height: 12.h),
              ...options.map(
                (option) => ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(option.label, style: Styles.bodyMd),
                  trailing: selectedValue == option.value
                      ? const Icon(
                          Icons.check_rounded,
                          color: AppColors.primary,
                        )
                      : null,
                  onTap: () => Navigator.of(context).pop(option.value),
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}
