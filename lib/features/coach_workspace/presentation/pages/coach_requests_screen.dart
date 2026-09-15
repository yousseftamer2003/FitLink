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
                        child: Text('Plan requests', style: Styles.headlineMd),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: Text(
                    'Clients request your published plans. Accept to assign, or reject if it is not a fit.',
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
                    child: state.visibleRequests.isEmpty
                        ? ListView(
                            children: [
                              CoachEmptyState(
                                icon: Icons.inbox_outlined,
                                title: 'No requests',
                                message: state.requestFilter ==
                                        CoachRequestFilter.pending
                                    ? 'You are caught up. New requests will show here.'
                                    : 'No plan requests yet.',
                              ),
                            ],
                          )
                        : ListView.separated(
                            padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 24.h),
                            itemCount: state.visibleRequests.length,
                            separatorBuilder: (_, _) => SizedBox(height: 12.h),
                            itemBuilder: (context, index) {
                              final request = state.visibleRequests[index];
                              return CoachRequestCard(
                                request: request,
                                onTap: () => context.pushNamed(
                                  Routes.coachRequestDetail,
                                  arguments: request.id,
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
