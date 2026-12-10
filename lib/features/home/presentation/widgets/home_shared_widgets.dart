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
  });

  final int? coachesCount;
  final int? plansCount;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: AppColors.primaryContainer.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.15)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _StatItem(value: '${coachesCount ?? 0}', label: context.l10n.hsCoaches),
          _Divider(),
          _StatItem(value: '${plansCount ?? 0}', label: context.l10n.hsPlans),
          _Divider(),
          _StatItem(
        value: context.l10n.hsLive,
        label: context.l10n.hsMarketplace,
      ),
        ],
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  const _StatItem({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value, style: Styles.marketplaceStat.copyWith(fontSize: 16.sp)),
        SizedBox(height: 2.h),
        Text(label, style: Styles.labelSm),
      ],
    );
  }
}

class _Divider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1,
      height: 28.h,
      color: AppColors.outlineVariant,
    );
  }
}
