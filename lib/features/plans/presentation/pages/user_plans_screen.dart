import 'package:fitlink_user/core/helpers/extensions.dart';
import 'package:fitlink_user/core/router/routes.dart';
import 'package:fitlink_user/core/theme/app_colors.dart';
import 'package:fitlink_user/core/theme/styles.dart';
import 'package:fitlink_user/core/widgets/async_state_views.dart';
import 'package:fitlink_user/features/plans/presentation/cubit/user_plans_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class UserPlansScreen extends StatelessWidget {
  const UserPlansScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('My Plans', style: Styles.titleLg),
        backgroundColor: AppColors.background,
        elevation: 0,
      ),
      body: BlocBuilder<UserPlansCubit, UserPlansState>(
        builder: (context, state) {
          return state.when(
            initial: () => const AsyncLoadingView(),
            loading: () => const AsyncLoadingView(),
            failure: (message) => AsyncErrorView(
              message: message,
              onRetry: () => context.read<UserPlansCubit>().load(),
            ),
            detail: (_) => const AsyncLoadingView(),
            success: (assigned, requests) {
              if (assigned.isEmpty && requests.isEmpty) {
                return const AsyncEmptyView(
                  message: 'You have no assigned plans or requests yet.',
                );
              }
              return ListView(
                padding: EdgeInsets.all(16.w),
                children: [
                  Text('Assigned', style: Styles.sectionTitle),
                  SizedBox(height: 12.h),
                  if (assigned.isEmpty)
                    Text('No active plans.', style: Styles.bodyMd)
                  else
                    ...assigned.map(
                      (item) => ListTile(
                        title: Text(item.parsedPlan?.title ?? 'Plan'),
                        subtitle: Text(
                          'Status: ${item.status} · Day ${item.currentDay}',
                        ),
                        onTap: () => context.pushNamed(
                          Routes.userPlanDetail,
                          arguments: item.trainingPlanId ?? item.id,
                        ),
                      ),
                    ),
                  SizedBox(height: 24.h),
                  Text('Requests', style: Styles.sectionTitle),
                  SizedBox(height: 12.h),
                  if (requests.isEmpty)
                    Text('No pending requests.', style: Styles.bodyMd)
                  else
                    ...requests.map(
                      (item) => ListTile(
                        title: Text(item.parsedPlan?.title ?? 'Plan request'),
                        subtitle: Text(item.status),
                      ),
                    ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}

class UserPlanDetailScreen extends StatelessWidget {
  const UserPlanDetailScreen({super.key, required this.planId});

  final String planId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('Plan details', style: Styles.titleLg),
        backgroundColor: AppColors.background,
        elevation: 0,
      ),
      body: BlocBuilder<UserPlansCubit, UserPlansState>(
        builder: (context, state) {
          return state.maybeWhen(
            loading: () => const AsyncLoadingView(),
            failure: (message) => AsyncErrorView(
              message: message,
              onRetry: () => context.read<UserPlansCubit>().loadDetail(planId),
            ),
            detail: (plan) {
              final parsed = plan.parsedPlan;
              return ListView(
                padding: EdgeInsets.all(16.w),
                children: [
                  Text(parsed?.title ?? 'Plan', style: Styles.headlineMd),
                  SizedBox(height: 8.h),
                  Text(
                    parsed?.description ?? 'Summary only until the coach accepts.',
                    style: Styles.bodyMd,
                  ),
                  SizedBox(height: 16.h),
                  Text('Day ${plan.currentDay}', style: Styles.labelLg),
                  SizedBox(height: 24.h),
                  Text('Meals', style: Styles.sectionTitle),
                  ...?parsed?.meals.map(
                    (meal) => ListTile(
                      title: Text(meal.name),
                      subtitle: Text('Day ${meal.dayNumber} · ${meal.mealType}'),
                    ),
                  ),
                  SizedBox(height: 16.h),
                  Text('Exercises', style: Styles.sectionTitle),
                  ...?parsed?.exercises.map(
                    (exercise) => ListTile(
                      title: Text(exercise.name),
                      subtitle: Text(
                        'Day ${exercise.dayNumber} · ${exercise.sets}x${exercise.reps}',
                      ),
                    ),
                  ),
                ],
              );
            },
            orElse: () => const AsyncLoadingView(),
          );
        },
      ),
    );
  }
}
