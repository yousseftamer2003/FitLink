import 'package:fitlink_user/core/theme/app_colors.dart';
import 'package:fitlink_user/core/theme/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fitlink_user/core/helpers/extensions.dart';

class HomeSearchBar extends StatelessWidget {
  const HomeSearchBar({
    super.key,
    required this.onTap,
    this.hint,
    this.showFilter = false,
    this.onFilterTap,
    this.onBand = false,
  });

  final VoidCallback onTap;
  final String? hint;
  final bool showFilter;
  final VoidCallback? onFilterTap;

  /// Glass treatment for a search bar that sits on the deep green band.
  final bool onBand;

  @override
  Widget build(BuildContext context) {
    final hintText = hint ?? context.l10n.seFieldHint;
    return Row(
      children: [
        Expanded(
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: onTap,
              borderRadius: BorderRadius.circular(12.r),
              child: Ink(
                height: 56.h,
                decoration: BoxDecoration(
                  color: onBand
                      ? AppColors.glassFill
                      : AppColors.surfaceContainerLowest,
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(
                    color: onBand
                        ? AppColors.glassBorder
                        : AppColors.outlineVariant,
                  ),
                  boxShadow: onBand
                      ? null
                      : [
                          BoxShadow(
                            color: AppColors.onSurface.withValues(alpha: 0.05),
                            blurRadius: 2,
                            offset: const Offset(0, 1),
                          ),
                        ],
                ),
                child: Row(
                  children: [
                    SizedBox(width: 16.w),
                    Icon(
                      Icons.search_rounded,
                      color: onBand ? AppColors.onBandMuted : AppColors.outline,
                      size: 20.sp,
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: Text(
                        hintText,
                        style: onBand
                            ? Styles.searchHint.copyWith(
                                color: AppColors.onBandMuted,
                              )
                            : Styles.searchHint,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        if (showFilter) ...[
          SizedBox(width: 12.w),
          _FilterButton(onTap: onFilterTap, onBand: onBand),
        ],
      ],
    );
  }
}

class _FilterButton extends StatelessWidget {
  const _FilterButton({this.onTap, this.onBand = false});

  final VoidCallback? onTap;
  final bool onBand;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12.r),
        child: Container(
          width: 48.w,
          height: 48.w,
          decoration: BoxDecoration(
            color: onBand
                ? AppColors.glassFill
                : AppColors.surfaceContainerLowest,
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(
              color: onBand ? AppColors.glassBorder : AppColors.outlineVariant,
            ),
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              Icon(
                Icons.tune_rounded,
                color: onBand ? AppColors.onBand : AppColors.onSurface,
                size: 22.sp,
              ),
              Positioned(
                top: 8.h,
                right: 8.w,
                child: Container(
                  width: 16.w,
                  height: 16.w,
                  decoration: const BoxDecoration(
                    color: AppColors.tertiaryContainer,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      '2',
                      style: TextStyle(
                        fontSize: 9.sp,
                        fontWeight: FontWeight.w700,
                        color: AppColors.onTertiaryContainer,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
