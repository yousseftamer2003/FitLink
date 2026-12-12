import 'package:fitlink_user/core/theme/app_colors.dart';
import 'package:fitlink_user/core/widgets/app_chip.dart';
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
    this.onBand = false,
  });

  final CoachesBrowseFilter selected;
  final ValueChanged<CoachesBrowseFilter> onSelected;
  final List<SpecializationEntity> specializations;
  final Set<int> selectedSpecializationIds;
  final ValueChanged<int> onSpecializationToggled;

  /// True when the row sits on the deep green band.
  final bool onBand;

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
              child: AppChip(
                label: option.label(context.l10n),
                selected: option == selected,
                onTap: () => onSelected(option),
                onBand: onBand,
              ),
            );
          }),
          ...specializations.map((item) {
            return Padding(
              padding: EdgeInsets.only(right: 8.w),
              child: AppChip(
                label: context.specializationLabel(item),
                selected: selectedSpecializationIds.contains(item.id),
                onTap: () => onSpecializationToggled(item.id),
                onBand: onBand,
              ),
            );
          }),
        ],
      ),
    );
  }
}
