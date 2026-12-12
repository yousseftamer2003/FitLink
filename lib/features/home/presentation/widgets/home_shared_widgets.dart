import 'package:fitlink_user/core/theme/app_colors.dart';
import 'package:fitlink_user/core/theme/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fitlink_user/core/helpers/extensions.dart';

class FilterChipRow extends StatelessWidget {
  const FilterChipRow({
    super.key,
    required this.filters,
    required this.onRemove,
  });

  final List<String> filters;
  final ValueChanged<String> onRemove;

  @override
  Widget build(BuildContext context) {
    if (filters.isEmpty) return const SizedBox.shrink();

    return Wrap(
      spacing: 8.w,
      runSpacing: 8.h,
      children: filters.map((filter) {
        return Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () => onRemove(filter),
            borderRadius: BorderRadius.circular(999.r),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
              decoration: BoxDecoration(
                color: AppColors.primaryContainer.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(999.r),
                border: Border.all(
                  color: AppColors.primary.withValues(alpha: 0.25),
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(filter, style: Styles.filterChip),
                  SizedBox(width: 6.w),
                  Icon(
                    Icons.close_rounded,
                    size: 16.sp,
                    color: AppColors.onPrimaryContainer,
                  ),
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}

class GoalChipWrap extends StatelessWidget {
  const GoalChipWrap({
    super.key,
    required this.goals,
    required this.selectedGoal,
    required this.onGoalSelected,
  });

  final List<String> goals;
  final String? selectedGoal;
  final ValueChanged<String> onGoalSelected;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8.w,
      runSpacing: 8.h,
      children: goals.map((goal) {
        final isSelected = goal == selectedGoal;
        return Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () => onGoalSelected(goal),
            borderRadius: BorderRadius.circular(999.r),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.primaryContainer
                    : AppColors.surfaceVariant,
                borderRadius: BorderRadius.circular(999.r),
              ),
              child: Text(
                goal,
                style: Styles.bodyMd.copyWith(
                  color: isSelected
                      ? AppColors.onPrimaryContainer
                      : AppColors.onSurfaceVariant,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}

class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.title,
    this.actionLabel,
    this.onAction,
  });

  final String title;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Text(title, style: Styles.sectionTitle)),
        if (actionLabel != null)
          TextButton(
            onPressed: onAction,
            style: TextButton.styleFrom(
              padding: EdgeInsets.zero,
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: Text(actionLabel!, style: Styles.sectionAction),
          ),
      ],
    );
  }
}

class MarketplaceStatsStrip extends StatelessWidget {
  const MarketplaceStatsStrip({
    super.key,
    this.coachesCount,
    this.plansCount,
    this.dark = false,
  });

  final int? coachesCount;
  final int? plansCount;

  /// Deep green surface with light text, used under the home band.
  final bool dark;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: dark ? null : AppColors.primaryContainer.withValues(alpha: 0.15),
        gradient: dark
            ? const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [AppColors.bandMid, AppColors.bandTop],
              )
            : null,
        borderRadius: BorderRadius.circular(20.r),
        border: dark
            ? null
            : Border.all(color: AppColors.primary.withValues(alpha: 0.15)),
        boxShadow: dark
            ? const [
                BoxShadow(
                  color: AppColors.cardShadow,
                  blurRadius: 24,
                  offset: Offset(0, 10),
                ),
              ]
            : null,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _StatItem(
            value: '${coachesCount ?? 0}',
            label: context.l10n.hsCoaches,
            dark: dark,
          ),
          _Divider(dark: dark),
          _StatItem(
            value: '${plansCount ?? 0}',
            label: context.l10n.hsPlans,
            dark: dark,
          ),
          _Divider(dark: dark),
          _StatItem(
            value: context.l10n.hsLive,
            label: context.l10n.hsMarketplace,
            dark: dark,
          ),
        ],
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  const _StatItem({
    required this.value,
    required this.label,
    this.dark = false,
  });

  final String value;
  final String label;
  final bool dark;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: Styles.marketplaceStat.copyWith(
            fontSize: 16.sp,
            color: dark ? AppColors.onBand : null,
          ),
        ),
        SizedBox(height: 2.h),
        Text(
          label,
          style: Styles.labelSm.copyWith(
            color: dark ? AppColors.onBandMuted : null,
          ),
        ),
      ],
    );
  }
}

class _Divider extends StatelessWidget {
  const _Divider({this.dark = false});

  final bool dark;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1,
      height: 28.h,
      color: dark ? Colors.white24 : AppColors.outlineVariant,
    );
  }
}
