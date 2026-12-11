import 'package:fitlink_user/core/theme/app_colors.dart';
import 'package:fitlink_user/core/theme/styles.dart';
import 'package:fitlink_user/core/widgets/primary_button.dart';
import 'package:fitlink_user/features/auth/domain/entities/specialization_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fitlink_user/core/helpers/extensions.dart';
import 'package:fitlink_user/core/localization/specialization_names.dart';

Future<List<SpecializationEntity>?> showSpecializationPicker({
  required BuildContext context,
  required List<SpecializationEntity> specializations,
  Set<int> initiallySelected = const {},
}) {
  return showModalBottomSheet<List<SpecializationEntity>>(
    context: context,
    isScrollControlled: true,
    backgroundColor: AppColors.surfaceContainerLowest,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
    ),
    builder: (context) => _SpecializationPickerSheet(
      specializations: specializations,
      initiallySelected: initiallySelected,
    ),
  );
}

class _SpecializationPickerSheet extends StatefulWidget {
  const _SpecializationPickerSheet({
    required this.specializations,
    required this.initiallySelected,
  });

  final List<SpecializationEntity> specializations;
  final Set<int> initiallySelected;

  @override
  State<_SpecializationPickerSheet> createState() =>
      _SpecializationPickerSheetState();
}

class _SpecializationPickerSheetState extends State<_SpecializationPickerSheet> {
  late final Set<int> _selected;

  @override
  void initState() {
    super.initState();
    _selected = Set<int>.from(widget.initiallySelected);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        16.w,
        12.h,
        16.w,
        16.h + MediaQuery.paddingOf(context).bottom,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 36.w,
              height: 4.h,
              decoration: BoxDecoration(
                color: AppColors.outlineVariant,
                borderRadius: BorderRadius.circular(999.r),
              ),
            ),
          ),
          SizedBox(height: 16.h),
          Text(context.l10n.spsTitle, style: Styles.titleLg),
          SizedBox(height: 8.h),
          Text(
            context.l10n.spsSubtitle,
            style: Styles.bodyMd,
          ),
          SizedBox(height: 16.h),
          Wrap(
            spacing: 8.w,
            runSpacing: 8.h,
            children: widget.specializations.map((item) {
              final selected = _selected.contains(item.id);
              return FilterChip(
                label: Text(context.specializationLabel(item)),
                selected: selected,
                showCheckmark: true,
                selectedColor: AppColors.primaryContainer,
                checkmarkColor: AppColors.onPrimaryContainer,
                labelStyle: Styles.labelLg.copyWith(
                  color: selected
                      ? AppColors.onPrimaryContainer
                      : AppColors.onSurfaceVariant,
                ),
                backgroundColor: AppColors.surfaceContainerHigh,
                side: BorderSide(
                  color: selected ? AppColors.primary : AppColors.outlineVariant,
                ),
                onSelected: (isSelected) {
                  setState(() {
                    if (isSelected) {
                      _selected.add(item.id);
                    } else {
                      _selected.remove(item.id);
                    }
                  });
                },
              );
            }).toList(),
          ),
          SizedBox(height: 24.h),
          PrimaryButton(
            label: context.l10n.spsShow,
            onPressed: () {
              if (_selected.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(context.l10n.spsError),
                    behavior: SnackBarBehavior.floating,
                  ),
                );
                return;
              }
              final chosen = widget.specializations
                  .where((item) => _selected.contains(item.id))
                  .toList();
              Navigator.of(context).pop(chosen);
            },
          ),
        ],
      ),
    );
  }
}
