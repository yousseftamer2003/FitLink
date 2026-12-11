import 'package:fitlink_user/core/theme/app_colors.dart';
import 'package:fitlink_user/core/theme/styles.dart';
import 'package:fitlink_user/features/auth/domain/entities/specialization_entity.dart';
import 'package:fitlink_user/features/home/domain/models/coaches_browse_filter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fitlink_user/core/helpers/extensions.dart';
import 'package:fitlink_user/core/localization/specialization_names.dart';

class CoachesFilterChips extends StatelessWidget {
  const CoachesFilterChips({
    super.key,
    required this.selected,
    required this.onSelected,
    required this.specializations,
    required this.selectedSpecializationIds,
    required this.onSpecializationToggled,
  });

  final CoachesBrowseFilter selected;
  final ValueChanged<CoachesBrowseFilter> onSelected;
  final List<SpecializationEntity> specializations;
  final Set<int> selectedSpecializationIds;
  final ValueChanged<int> onSpecializationToggled;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Row(
        children: [
          ...CoachesBrowseFilter.values.map((option) {
            return Padding(
              padding: EdgeInsets.only(right: 8.w),
              child: _Chip(
                label: option.label(context.l10n),
                isSelected: option == selected,
                onTap: () => onSelected(option),
              ),
            );
          }),
          ...specializations.map((item) {
            return Padding(
              padding: EdgeInsets.only(right: 8.w),
              child: _Chip(
                label: context.specializationLabel(item),
                isSelected: selectedSpecializationIds.contains(item.id),
                onTap: () => onSpecializationToggled(item.id),
              ),
            );
          }),
        ],
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(999.r),
        child: Semantics(
          button: true,
          selected: isSelected,
          label: label,
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: 48.h),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.primaryContainer
                    : AppColors.surfaceVariant,
                borderRadius: BorderRadius.circular(999.r),
              ),
              child: Text(
                label,
                style: Styles.bodyMd.copyWith(
                  color: isSelected
                      ? AppColors.onPrimaryContainer
                      : AppColors.onSurfaceVariant,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
