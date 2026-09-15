import 'package:fitlink_user/core/helpers/extensions.dart';
import 'package:fitlink_user/core/router/routes.dart';
import 'package:fitlink_user/core/theme/app_colors.dart';
import 'package:fitlink_user/core/theme/styles.dart';
import 'package:fitlink_user/features/coach_workspace/domain/models/coach_workspace_models.dart';
import 'package:fitlink_user/features/coach_workspace/presentation/cubit/coach_workspace_cubit.dart';
import 'package:fitlink_user/features/coach_workspace/presentation/cubit/coach_workspace_state.dart';
import 'package:fitlink_user/features/coach_workspace/presentation/widgets/coach_workspace_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CoachPlansScreen extends StatelessWidget {
  const CoachPlansScreen({super.key, this.showBackButton = false});

  final bool showBackButton;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.pushNamed(Routes.coachPlanEditor),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.onPrimary,
        tooltip: 'Create plan',
        child: const Icon(Icons.add_rounded),
      ),
      body: SafeArea(
        child: BlocBuilder<CoachWorkspaceCubit, CoachWorkspaceState>(
          builder: (context, state) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.fromLTRB(8.w, 8.h, 16.w, 8.h),
                  child: Row(
                    children: [
                      if (showBackButton)
                        IconButton(
                          onPressed: context.pop,
                          icon: const Icon(Icons.arrow_back_rounded),
                        )
                      else
                        SizedBox(width: 8.w),
                      Expanded(
                        child: Text('Training plans', style: Styles.headlineMd),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: Text(
                    'Publish plans clients can request. Add meals and exercises after you save a draft.',
                    style: Styles.bodyMd,
                  ),
                ),
                SizedBox(height: 16.h),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: CoachFilterChips<CoachPlanFilter>(
                    options: CoachPlanFilter.values,
                    selected: state.planFilter,
                    labelOf: (filter) => filter.label,
                    onSelected: context.read<CoachWorkspaceCubit>().setPlanFilter,
                  ),
                ),
                SizedBox(height: 16.h),
                Expanded(
                  child: RefreshIndicator(
                    color: AppColors.primary,
                    onRefresh: context.read<CoachWorkspaceCubit>().refresh,
                    child: state.visiblePlans.isEmpty
                        ? ListView(
                            children: [
                              CoachEmptyState(
                                icon: Icons.fitness_center_rounded,
                                title: 'No plans yet',
                                message:
                                    'Create a plan with a title and price, then add meals and exercises.',
                                actionLabel: 'Create plan',
                                onAction: () =>
                                    context.pushNamed(Routes.coachPlanEditor),
                              ),
                            ],
                          )
                        : ListView.separated(
                            padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 96.h),
                            itemCount: state.visiblePlans.length,
                            separatorBuilder: (_, _) => SizedBox(height: 12.h),
                            itemBuilder: (context, index) {
                              final plan = state.visiblePlans[index];
                              return CoachPlanCard(
                                plan: plan,
                                onTap: () => context.pushNamed(
                                  Routes.coachPlanDetail,
                                  arguments: plan.id,
                                ),
                              );
                            },
                          ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
