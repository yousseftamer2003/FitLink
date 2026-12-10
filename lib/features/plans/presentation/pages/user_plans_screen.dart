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
        title: Text(context.l10n.plansTitle, style: Styles.titleLg),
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
                return AsyncEmptyView(
                  message: context.l10n.plansEmpty,
                );
              }

              return RefreshIndicator(
                color: AppColors.primary,
                onRefresh: cubit.load,
                child: ListView(
                  padding: EdgeInsets.all(16.w),
                  children: [
                    Text(context.l10n.plansSubscriptions, style: Styles.sectionTitle),
                    SizedBox(height: 8.h),
                    Text(
                      context.l10n.plansSubscriptionsHint,
                      style: Styles.bodyMd,
                    ),
                    SizedBox(height: 12.h),
                    if (subscriptions.isEmpty)
                      Text(context.l10n.plansNoSubscriptions, style: Styles.bodyMd)
                    else ...[
                      if (active.isNotEmpty) ...[
                        Text(context.l10n.plansActive, style: Styles.labelLg),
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
                              tooltip: context.l10n.commonMessage,
                              onPressed: () => context.pushNamed(
                                Routes.chatThread,
                                arguments: ChatThreadArgs(
                                  receiverId: item.coachId,
                                  peerName: item.coachName ?? context.l10n.commonCoach,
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
                        Text(context.l10n.plansPendingReview, style: Styles.labelLg),
                        SizedBox(height: 8.h),
                        ...pending.map(
                          (item) => SubscriptionListTile(subscription: item),
                        ),
                        SizedBox(height: 16.h),
                      ],
                      if (inactive.isNotEmpty) ...[
                        Text(context.l10n.plansPastRequests, style: Styles.labelLg),
                        SizedBox(height: 8.h),
                        ...inactive.map(
                          (item) => SubscriptionListTile(subscription: item),
                        ),
                        SizedBox(height: 16.h),
                      ],
                    ],
                    SizedBox(height: 8.h),
                    Text(context.l10n.plansAssigned, style: Styles.sectionTitle),
                    SizedBox(height: 12.h),
                    if (assigned.isEmpty)
                      Text(context.l10n.plansNoAssignments, style: Styles.bodyMd)
                    else
                      ...assigned.map(
                        (item) => ListTile(
                          contentPadding: EdgeInsets.zero,
                          title: Text(item.parsedPlan?.title ?? context.l10n.commonPlan),
                          subtitle: Text(
                            context.l10n.plansStatusDay(item.status, item.currentDay),
                          ),
                          onTap: () => context.pushNamed(
                            Routes.userPlanDetail,
                            arguments: item.trainingPlanId ?? item.id,
                          ),
                        ),
                      ),
                    SizedBox(height: 24.h),
                    Text(context.l10n.plansRequests, style: Styles.sectionTitle),
                    SizedBox(height: 12.h),
                    if (requests.isEmpty)
                      Text(context.l10n.plansNoRequests, style: Styles.bodyMd)
                    else
                      ...requests.map(
                        (item) => ListTile(
                          contentPadding: EdgeInsets.zero,
                          title: Text(item.parsedPlan?.title ?? context.l10n.plansPlanRequest),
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
        title: Text(context.l10n.plansDetails, style: Styles.titleLg),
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
                  Text(parsed?.title ?? context.l10n.commonPlan, style: Styles.headlineMd),
                  SizedBox(height: 8.h),
                  Text(
                    parsed?.description ??
                        context.l10n.plansSummaryOnly,
                    style: Styles.bodyMd,
                  ),
                  SizedBox(height: 16.h),
                  Text(context.l10n.commonDay(plan.currentDay), style: Styles.labelLg),
                  SizedBox(height: 24.h),
                  Text(context.l10n.plansMeals, style: Styles.sectionTitle),
                  ...?parsed?.meals.map(
                    (meal) => ListTile(
                      title: Text(meal.name),
                      subtitle: Text(
                        context.l10n.plansDayMeal(meal.dayNumber, meal.mealType),
                      ),
                    ),
                  ),
                  SizedBox(height: 16.h),
                  Text(context.l10n.plansExercises, style: Styles.sectionTitle),
                  ...?parsed?.exercises.map(
                    (exercise) => ListTile(
                      title: Text(exercise.name),
                      subtitle: Text(
                        context.l10n.plansDayExercise(
                          exercise.dayNumber,
                          exercise.sets ?? 0,
                          exercise.reps ?? 0,
                        ),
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
