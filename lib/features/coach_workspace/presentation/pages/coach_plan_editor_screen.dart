import 'package:fitlink_user/core/helpers/extensions.dart';
import 'package:fitlink_user/core/theme/app_colors.dart';
import 'package:fitlink_user/core/theme/styles.dart';
import 'package:fitlink_user/core/widgets/primary_button.dart';
import 'package:fitlink_user/features/auth/presentation/ui/widgets/auth_text_field.dart';
import 'package:fitlink_user/features/coach_workspace/domain/models/coach_workspace_models.dart';
import 'package:fitlink_user/features/coach_workspace/presentation/cubit/coach_workspace_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fitlink_user/core/localization/labels.dart';

class CoachPlanEditorScreen extends StatefulWidget {
  const CoachPlanEditorScreen({super.key, this.planId});

  final String? planId;

  @override
  State<CoachPlanEditorScreen> createState() => _CoachPlanEditorScreenState();
}

class _CoachPlanEditorScreenState extends State<CoachPlanEditorScreen> {
  late final TextEditingController _title;
  late final TextEditingController _description;
  late final TextEditingController _goal;
  late final TextEditingController _duration;
  late final TextEditingController _price;
  late final TextEditingController _level;
  late final TextEditingController _notes;
  CoachPlanStatus _status = CoachPlanStatus.draft;

  @override
  void initState() {
    super.initState();
    final plan = widget.planId == null
        ? null
        : context.read<CoachWorkspaceCubit>().state.planById(widget.planId!);
    _title = TextEditingController(text: plan?.title ?? '');
    _description = TextEditingController(text: plan?.description ?? '');
    _goal = TextEditingController(text: plan?.goal ?? '');
    _duration = TextEditingController(
      text: plan?.durationDays?.toString() ?? '',
    );
    _price = TextEditingController(
      text: plan?.price.toStringAsFixed(0) ?? '',
    );
    _level = TextEditingController(text: plan?.experienceLevel ?? '');
    _notes = TextEditingController(text: plan?.notes ?? '');
    _status = plan?.status ?? CoachPlanStatus.draft;
  }

  @override
  void dispose() {
    _title.dispose();
    _description.dispose();
    _goal.dispose();
    _duration.dispose();
    _price.dispose();
    _level.dispose();
    _notes.dispose();
    super.dispose();
  }

  void _save() {
    final title = _title.text.trim();
    final price = double.tryParse(_price.text.trim());
    if (title.isEmpty || price == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(context.l10n.peTitlePriceRequired),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    final existing = widget.planId == null
        ? null
        : context.read<CoachWorkspaceCubit>().state.planById(widget.planId!);

    final plan = CoachPlan(
      id: existing?.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      description: _description.text.trim().isEmpty
          ? null
          : _description.text.trim(),
      goal: _goal.text.trim().isEmpty ? null : _goal.text.trim(),
      durationDays: int.tryParse(_duration.text.trim()),
      price: price,
      experienceLevel:
          _level.text.trim().isEmpty ? null : _level.text.trim(),
      status: _status,
      notes: _notes.text.trim().isEmpty ? null : _notes.text.trim(),
      meals: existing?.meals ?? const [],
      exercises: existing?.exercises ?? const [],
    );

    context.read<CoachWorkspaceCubit>().upsertPlan(plan);
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final fill = AppColors.surfaceContainerLowest;
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(8.w, 8.h, 16.w, 8.h),
              child: Row(
                children: [
                  IconButton(
                    onPressed: context.pop,
                    icon: const Icon(Icons.arrow_back_rounded),
                  ),
                  Expanded(
                    child: Text(
                      widget.planId == null
              ? context.l10n.peCreatePlan
              : context.l10n.pdEditPlan,
                      style: Styles.headlineMd,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 24.h),
                children: [
                  Text(
                    context.l10n.pePriceRequired,
                    style: Styles.bodyMd,
                  ),
                  SizedBox(height: 16.h),
                  AuthTextField(
                    label: context.l10n.peTitle,
                    hint: context.l10n.peTitleHint,
                    controller: _title,
                    fillColor: fill,
                  ),
                  SizedBox(height: 12.h),
                  AuthTextField(
                    label: context.l10n.pePrice,
                    hint: '499',
                    controller: _price,
                    keyboardType: TextInputType.number,
                    fillColor: fill,
                  ),
                  SizedBox(height: 12.h),
                  AuthTextField(
                    label: context.l10n.peDescription,
                    hint: context.l10n.peDescriptionHint,
                    controller: _description,
                    fillColor: fill,
                    height: 88,
                  ),
                  SizedBox(height: 12.h),
                  AuthTextField(
                    label: context.l10n.peGoal,
                    hint: context.l10n.peGoalHint,
                    controller: _goal,
                    fillColor: fill,
                  ),
                  SizedBox(height: 12.h),
                  AuthTextField(
                    label: context.l10n.peDuration,
                    hint: '28',
                    controller: _duration,
                    keyboardType: TextInputType.number,
                    fillColor: fill,
                  ),
                  SizedBox(height: 12.h),
                  AuthTextField(
                    label: context.l10n.peLevel,
                    hint: context.l10n.peLevelHint,
                    controller: _level,
                    fillColor: fill,
                  ),
                  SizedBox(height: 12.h),
                  AuthTextField(
                    label: context.l10n.peNotes,
                    hint: context.l10n.peNotesHint,
                    controller: _notes,
                    fillColor: fill,
                  ),
                  SizedBox(height: 16.h),
                  Text(context.l10n.peStatus, style: Styles.authInputLabel),
                  SizedBox(height: 8.h),
                  Wrap(
                    spacing: 8.w,
                    children: CoachPlanStatus.values.map((status) {
                      final selected = status == _status;
                      return ChoiceChip(
                        label: Text(status.label(context.l10n)),
                        selected: selected,
                        selectedColor: AppColors.primaryContainer,
                        onSelected: (_) => setState(() => _status = status),
                      );
                    }).toList(),
                  ),
                  SizedBox(height: 32.h),
                  PrimaryButton(label: context.l10n.peSave, onPressed: _save),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
