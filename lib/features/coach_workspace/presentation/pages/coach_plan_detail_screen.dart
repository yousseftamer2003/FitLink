import 'package:fitlink_user/core/helpers/extensions.dart';
import 'package:fitlink_user/core/router/routes.dart';
import 'package:fitlink_user/core/theme/app_colors.dart';
import 'package:fitlink_user/core/theme/styles.dart';
import 'package:fitlink_user/core/widgets/primary_button.dart';
import 'package:fitlink_user/features/coach_workspace/domain/models/coach_workspace_models.dart';
import 'package:fitlink_user/features/coach_workspace/presentation/cubit/coach_workspace_cubit.dart';
import 'package:fitlink_user/features/coach_workspace/presentation/cubit/coach_workspace_state.dart';
import 'package:fitlink_user/features/coach_workspace/presentation/widgets/coach_workspace_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CoachPlanDetailScreen extends StatelessWidget {
  const CoachPlanDetailScreen({super.key, required this.planId});

  final String planId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: BlocBuilder<CoachWorkspaceCubit, CoachWorkspaceState>(
          builder: (context, state) {
            final plan = state.planById(planId);
            if (plan == null) {
              return const Center(child: Text('Plan not found'));
            }

            return Column(
              children: [
                Padding(
                  padding: EdgeInsets.fromLTRB(8.w, 8.h, 8.w, 8.h),
                  child: Row(
                    children: [
                      IconButton(
                        onPressed: context.pop,
                        icon: const Icon(Icons.arrow_back_rounded),
                      ),
                      Expanded(
                        child: Text(plan.title, style: Styles.headlineMd),
                      ),
                      IconButton(
                        tooltip: 'Edit plan',
                        onPressed: () => context.pushNamed(
                          Routes.coachPlanEditor,
                          arguments: plan.id,
                        ),
                        icon: const Icon(Icons.edit_outlined),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: ListView(
                    padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 24.h),
                    children: [
                      CoachSurfaceCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(plan.statusLabel, style: Styles.labelSm.copyWith(color: AppColors.primary)),
                            SizedBox(height: 8.h),
                            Text(
                              plan.description ?? 'No description yet.',
                              style: Styles.bodyMd,
                            ),
                            SizedBox(height: 16.h),
                            Wrap(
                              spacing: 8.w,
                              runSpacing: 8.h,
                              children: [
                                _MetaChip(label: '\$${plan.price.toStringAsFixed(0)}'),
                                if (plan.durationDays != null)
                                  _MetaChip(label: '${plan.durationDays} days'),
                                if (plan.goal != null) _MetaChip(label: plan.goal!),
                                if (plan.experienceLevel != null)
                                  _MetaChip(label: plan.experienceLevel!),
                              ],
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 24.h),
                      CoachSectionHeader(
                        title: 'Exercises',
                        actionLabel: 'Add',
                        onAction: () => _addExercise(context, plan.id),
                      ),
                      SizedBox(height: 12.h),
                      if (plan.exercises.isEmpty)
                        Text(
                          'No exercises yet. Add day, sets, reps, muscle group, and equipment.',
                          style: Styles.bodyMd,
                        )
                      else
                        ...plan.exercises.map(
                          (exercise) => Padding(
                            padding: EdgeInsets.only(bottom: 8.h),
                            child: CoachSurfaceCard(
                              padding: EdgeInsets.all(16.w),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Day ${exercise.dayNumber} · ${exercise.name}',
                                          style: Styles.coachHeadline,
                                        ),
                                        Text(
                                          '${exercise.sets}×${exercise.reps} · ${exercise.restSeconds}s rest · ${exercise.muscleLabel} · ${exercise.equipmentLabel}',
                                          style: Styles.labelSm,
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      SizedBox(height: 24.h),
                      CoachSectionHeader(
                        title: 'Meals',
                        actionLabel: 'Add',
                        onAction: () => _addMeal(context, plan.id),
                      ),
                      SizedBox(height: 12.h),
                      if (plan.meals.isEmpty)
                        Text(
                          'No meals yet. Add a day number, name, and meal type.',
                          style: Styles.bodyMd,
                        )
                      else
                        ...plan.meals.map(
                          (meal) => Padding(
                            padding: EdgeInsets.only(bottom: 8.h),
                            child: CoachSurfaceCard(
                              padding: EdgeInsets.all(16.w),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Day ${meal.dayNumber} · ${meal.mealTypeLabel}',
                                    style: Styles.labelSm,
                                  ),
                                  Text(meal.name, style: Styles.coachHeadline),
                                  if (meal.calories != null)
                                    Text(
                                      '${meal.calories} kcal · P${meal.proteinG ?? 0} C${meal.carbsG ?? 0} F${meal.fatG ?? 0}',
                                      style: Styles.labelSm,
                                    ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      if (plan.notes != null) ...[
                        SizedBox(height: 24.h),
                        Text('Notes', style: Styles.titleLg),
                        SizedBox(height: 8.h),
                        Text(plan.notes!, style: Styles.bodyMd),
                      ],
                      SizedBox(height: 32.h),
                      OutlinedButton(
                        onPressed: () => _confirmDelete(context, plan),
                        style: OutlinedButton.styleFrom(
                          minimumSize: Size.fromHeight(56.h),
                          side: const BorderSide(color: AppColors.error),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16.r),
                          ),
                        ),
                        child: Text(
                          'Delete plan',
                          style: Styles.labelLg.copyWith(color: AppColors.error),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  void _confirmDelete(BuildContext context, CoachPlan plan) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: AppColors.surfaceContainerLowest,
          title: Text('Delete ${plan.title}?', style: Styles.titleLg),
          content: Text(
            'This removes the plan and its meals and exercises from this workspace.',
            style: Styles.bodyMd,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
                context.read<CoachWorkspaceCubit>().deletePlan(plan.id);
                context.pop();
              },
              child: Text(
                'Delete',
                style: Styles.labelLg.copyWith(color: AppColors.error),
              ),
            ),
          ],
        );
      },
    );
  }

  Future<void> _addMeal(BuildContext context, String planId) async {
    final cubit = context.read<CoachWorkspaceCubit>();
    final nameController = TextEditingController();
    final dayController = TextEditingController(text: '1');
    CoachMealType type = CoachMealType.breakfast;

    final saved = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surfaceContainerLowest,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      builder: (sheetContext) {
        return Padding(
          padding: EdgeInsets.fromLTRB(
            16.w,
            16.h,
            16.w,
            16.h + MediaQuery.viewInsetsOf(sheetContext).bottom,
          ),
          child: StatefulBuilder(
            builder: (context, setSheetState) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Add meal', style: Styles.titleLg),
                  SizedBox(height: 12.h),
                  TextField(
                    controller: nameController,
                    decoration: const InputDecoration(labelText: 'Name'),
                  ),
                  TextField(
                    controller: dayController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'Day number'),
                  ),
                  DropdownButton<CoachMealType>(
                    value: type,
                    isExpanded: true,
                    items: CoachMealType.values
                        .map(
                          (value) => DropdownMenuItem(
                            value: value,
                            child: Text(
                              CoachPlanMeal(
                                id: '',
                                dayNumber: 1,
                                name: '',
                                mealType: value,
                              ).mealTypeLabel,
                            ),
                          ),
                        )
                        .toList(),
                    onChanged: (value) {
                      if (value == null) return;
                      setSheetState(() => type = value);
                    },
                  ),
                  SizedBox(height: 12.h),
                  PrimaryButton(
                    label: 'Save meal',
                    onPressed: () => Navigator.pop(sheetContext, true),
                  ),
                ],
              );
            },
          ),
        );
      },
    );

    if (saved == true && nameController.text.trim().isNotEmpty) {
      cubit.addMeal(
        planId,
        CoachPlanMeal(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          dayNumber: int.tryParse(dayController.text) ?? 1,
          name: nameController.text.trim(),
          mealType: type,
        ),
      );
    }
  }

  Future<void> _addExercise(BuildContext context, String planId) async {
    final cubit = context.read<CoachWorkspaceCubit>();
    final nameController = TextEditingController();
    final dayController = TextEditingController(text: '1');
    CoachMuscleGroup muscle = CoachMuscleGroup.fullBody;
    CoachExerciseEquipment equipment = CoachExerciseEquipment.bodyweight;

    final saved = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surfaceContainerLowest,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      builder: (sheetContext) {
        return Padding(
          padding: EdgeInsets.fromLTRB(
            16.w,
            16.h,
            16.w,
            16.h + MediaQuery.viewInsetsOf(sheetContext).bottom,
          ),
          child: StatefulBuilder(
            builder: (context, setSheetState) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Add exercise', style: Styles.titleLg),
                  SizedBox(height: 12.h),
                  TextField(
                    controller: nameController,
                    decoration: const InputDecoration(labelText: 'Name'),
                  ),
                  TextField(
                    controller: dayController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'Day number'),
                  ),
                  DropdownButton<CoachMuscleGroup>(
                    value: muscle,
                    isExpanded: true,
                    items: CoachMuscleGroup.values
                        .map(
                          (value) => DropdownMenuItem(
                            value: value,
                            child: Text(value.name),
                          ),
                        )
                        .toList(),
                    onChanged: (value) {
                      if (value == null) return;
                      setSheetState(() => muscle = value);
                    },
                  ),
                  DropdownButton<CoachExerciseEquipment>(
                    value: equipment,
                    isExpanded: true,
                    items: CoachExerciseEquipment.values
                        .map(
                          (value) => DropdownMenuItem(
                            value: value,
                            child: Text(value.name),
                          ),
                        )
                        .toList(),
                    onChanged: (value) {
                      if (value == null) return;
                      setSheetState(() => equipment = value);
                    },
                  ),
                  SizedBox(height: 12.h),
                  PrimaryButton(
                    label: 'Save exercise',
                    onPressed: () => Navigator.pop(sheetContext, true),
                  ),
                ],
              );
            },
          ),
        );
      },
    );

    if (saved == true && nameController.text.trim().isNotEmpty) {
      cubit.addExercise(
        planId,
        CoachPlanExercise(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          dayNumber: int.tryParse(dayController.text) ?? 1,
          name: nameController.text.trim(),
          sets: 3,
          reps: 10,
          restSeconds: 60,
          muscleGroup: muscle,
          equipment: equipment,
        ),
      );
    }
  }
}

class _MetaChip extends StatelessWidget {
  const _MetaChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(999.r),
      ),
      child: Text(label, style: Styles.labelSm),
    );
  }
}
