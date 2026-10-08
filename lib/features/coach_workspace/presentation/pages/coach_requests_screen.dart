import 'package:fitlink_user/core/helpers/extensions.dart';
import 'package:fitlink_user/core/router/routes.dart';
import 'package:fitlink_user/core/theme/app_colors.dart';
import 'package:fitlink_user/core/theme/styles.dart';
import 'package:fitlink_user/features/coach_workspace/domain/models/coach_workspace_models.dart';
import 'package:fitlink_user/features/coach_workspace/presentation/cubit/coach_workspace_cubit.dart';
import 'package:fitlink_user/features/coach_workspace/presentation/cubit/coach_workspace_state.dart';
import 'package:fitlink_user/features/coach_workspace/presentation/widgets/coach_subscription_card.dart';
import 'package:fitlink_user/features/coach_workspace/presentation/widgets/coach_workspace_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CoachRequestsScreen extends StatelessWidget {
  const CoachRequestsScreen({super.key, this.showBackButton = false});

  final bool showBackButton;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: BlocBuilder<CoachWorkspaceCubit, CoachWorkspaceState>(
          builder: (context, state) {
            final items = state.visibleSubscriptions;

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
                        child: Text(
                          'Subscriptions',
                          style: Styles.headlineMd,
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: Text(
                    'Monthly coaching requests and ready-plan purchases appear here. Accept to activate at the saved price.',
                    style: Styles.bodyMd,
                  ),
                ),
                SizedBox(height: 16.h),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: CoachFilterChips<CoachRequestFilter>(
                    options: CoachRequestFilter.values,
                    selected: state.requestFilter,
                    labelOf: (filter) => filter.label,
                    onSelected:
                        context.read<CoachWorkspaceCubit>().setRequestFilter,
                  ),
                ),
                SizedBox(height: 16.h),
                Expanded(
                  child: RefreshIndicator(
                    color: AppColors.primary,
                    onRefresh: context.read<CoachWorkspaceCubit>().refresh,
                    child: items.isEmpty
                        ? ListView(
                            children: [
                              CoachEmptyState(
                                icon: Icons.inbox_outlined,
                                title: 'No subscriptions',
                                message: state.requestFilter ==
                                        CoachRequestFilter.pending
                                    ? 'You are caught up. New subscription requests will show here.'
                                    : 'No subscription history yet.',
                              ),
                            ],
                          )
                        : ListView.separated(
                            padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 24.h),
                            itemCount: items.length,
                            separatorBuilder: (_, __) => SizedBox(height: 12.h),
                            itemBuilder: (context, index) {
                              final subscription = items[index];
                              return CoachSubscriptionCard(
                                subscription: subscription,
                                onTap: () => context.pushNamed(
                                  Routes.coachSubscriptionDetail,
                                  arguments: subscription.id,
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
