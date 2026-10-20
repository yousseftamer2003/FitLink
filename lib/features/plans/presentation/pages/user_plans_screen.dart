import 'package:fitlink_user/core/helpers/extensions.dart';
import 'package:fitlink_user/core/router/routes.dart';
import 'package:fitlink_user/core/theme/app_colors.dart';
import 'package:fitlink_user/core/theme/styles.dart';
import 'package:fitlink_user/core/widgets/async_state_views.dart';
import 'package:fitlink_user/features/plans/presentation/cubit/user_plans_cubit.dart';
import 'package:fitlink_user/features/chat/presentation/chat_thread_args.dart';
import 'package:fitlink_user/features/subscriptions/domain/entities/subscription_entity.dart';
import 'package:fitlink_user/features/subscriptions/presentation/widgets/subscription_list_tile.dart';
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
        title: Text('Plans & subscriptions', style: Styles.titleLg),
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
            success: (assigned, requests, subscriptions) {
              final cubit = context.read<UserPlansCubit>();
              final active = cubit.activeSubscriptions(subscriptions);
              final pending = cubit.pendingSubscriptions(subscriptions);
              final inactive = cubit.inactiveSubscriptions(subscriptions);

              if (assigned.isEmpty &&
                  requests.isEmpty &&
                  subscriptions.isEmpty) {
                return const AsyncEmptyView(
                  message:
                      'You have no subscriptions or plans yet. Subscribe from a coach profile.',
                );
              }

              return RefreshIndicator(
                color: AppColors.primary,
                onRefresh: cubit.load,
                child: ListView(
                  padding: EdgeInsets.all(16.w),
                  children: [
                    Text('Subscriptions', style: Styles.sectionTitle),
                    SizedBox(height: 8.h),
                    Text(
                      'Monthly coaching and ready-made plans you requested from coaches.',
                      style: Styles.bodyMd,
                    ),
                    SizedBox(height: 12.h),
                    if (subscriptions.isEmpty)
                      Text('No subscriptions yet.', style: Styles.bodyMd)
                    else ...[
                      if (active.isNotEmpty) ...[
                        Text('Active', style: Styles.labelLg),
                        SizedBox(height: 8.h),
                        ...active.map(
                          (item) => SubscriptionListTile(
                            subscription: item,
                            onTap: item.type == SubscriptionType.plan &&
                                    item.trainingPlanId != null
                                ? () => context.pushNamed(
                                      Routes.userPlanDetail,
                                      arguments: item.trainingPlanId,
                                    )
                                : null,
                            trailing: IconButton(
                              tooltip: 'Message',
                              onPressed: () => context.pushNamed(
                                Routes.chatThread,
                                arguments: ChatThreadArgs(
                                  receiverId: item.coachId,
                                  peerName: item.coachName ?? 'Coach',
                                ),
                              ),
                              icon: Icon(
                                Icons.chat_bubble_outline_rounded,
                                color: AppColors.primary,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 16.h),
                      ],
                      if (pending.isNotEmpty) ...[
                        Text('Pending coach review', style: Styles.labelLg),
                        SizedBox(height: 8.h),
                        ...pending.map(
                          (item) => SubscriptionListTile(subscription: item),
                        ),
                        SizedBox(height: 16.h),
                      ],
                      if (inactive.isNotEmpty) ...[
                        Text('Past requests', style: Styles.labelLg),
                        SizedBox(height: 8.h),
                        ...inactive.map(
                          (item) => SubscriptionListTile(subscription: item),
                        ),
                        SizedBox(height: 16.h),
                      ],
                    ],
                    SizedBox(height: 8.h),
                    Text('Assigned plans', style: Styles.sectionTitle),
                    SizedBox(height: 12.h),
                    if (assigned.isEmpty)
                      Text('No active plan assignments.', style: Styles.bodyMd)
                    else
                      ...assigned.map(
                        (item) => ListTile(
                          contentPadding: EdgeInsets.zero,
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
                    Text('Plan requests', style: Styles.sectionTitle),
                    SizedBox(height: 12.h),
                    if (requests.isEmpty)
                      Text('No pending plan requests.', style: Styles.bodyMd)
                    else
                      ...requests.map(
                        (item) => ListTile(
                          contentPadding: EdgeInsets.zero,
                          title: Text(item.parsedPlan?.title ?? 'Plan request'),
                          subtitle: Text(item.status),
                        ),
                      ),
                  ],
                ),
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
                    parsed?.description ??
                        'Summary only until the coach accepts.',
                    style: Styles.bodyMd,
                  ),
                  SizedBox(height: 16.h),
                  Text('Day ${plan.currentDay}', style: Styles.labelLg),
                  SizedBox(height: 24.h),
                  Text('Meals', style: Styles.sectionTitle),
                  ...?parsed?.meals.map(
                    (meal) => ListTile(
                      title: Text(meal.name),
                      subtitle: Text(
                        'Day ${meal.dayNumber} · ${meal.mealType}',
                      ),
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
