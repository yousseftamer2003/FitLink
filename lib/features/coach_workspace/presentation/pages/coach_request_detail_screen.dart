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

class CoachRequestDetailScreen extends StatelessWidget {
  const CoachRequestDetailScreen({super.key, required this.requestId});

  final String requestId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: BlocBuilder<CoachWorkspaceCubit, CoachWorkspaceState>(
          builder: (context, state) {
            final request = state.requestById(requestId);
            if (request == null) {
              return const Center(child: Text('Request not found'));
            }

            final pending = request.status == CoachAssignmentStatus.pending;

            return Column(
              children: [
                Padding(
                  padding: EdgeInsets.fromLTRB(8.w, 8.h, 16.w, 8.h),
                  child: Row(
                    children: [
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.arrow_back_rounded),
                      ),
                      Expanded(
                        child: Text(
                          'Request details',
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
                      CoachSurfaceCard(
                        child: Column(
                          children: [
                            _DetailRow(
                              icon: Icons.fitness_center_rounded,
                              label: 'PLAN',
                              value: request.planTitle,
                            ),
                            SizedBox(height: 16.h),
                            _DetailRow(
                              icon: Icons.payments_outlined,
                              label: 'PRICE',
                              value: '\$${request.planPrice.toStringAsFixed(0)}',
                            ),
                            SizedBox(height: 16.h),
                            _DetailRow(
                              icon: Icons.person_outline_rounded,
                              label: 'CLIENT',
                              value: request.clientName,
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 16.h),
                      CoachSurfaceCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text('The brief', style: Styles.titleLg),
                                const Spacer(),
                                Text(
                                  request.status.name,
                                  style: Styles.labelSm.copyWith(
                                    color: pending
                                        ? AppColors.primary
                                        : AppColors.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 8.h),
                            Text(
                              'Goal: ${request.clientGoal}',
                              style: Styles.bodyMd.copyWith(
                                color: AppColors.onSurface,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            SizedBox(height: 8.h),
                            Text(
                              request.clientNote ??
                                  'The client requested this plan. Accept to assign it and unlock full details for them.',
                              style: Styles.bodyMd,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                if (pending)
                  Padding(
                    padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 16.h),
                    child: Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () => _confirmReject(context, request),
                            style: OutlinedButton.styleFrom(
                              minimumSize: Size.fromHeight(56.h),
                              side: const BorderSide(color: AppColors.error),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16.r),
                              ),
                            ),
                            child: Text(
                              'Reject',
                              style: Styles.labelLg.copyWith(
                                color: AppColors.error,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 12.w),
                        Expanded(
                          child: PrimaryButton(
                            label: 'Accept',
                            onPressed: () => _confirmAccept(context, request),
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

  void _confirmAccept(BuildContext context, CoachPlanRequest request) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: AppColors.surfaceContainerLowest,
          title: Text('Accept this request?', style: Styles.titleLg),
          content: Text(
            'This assigns ${request.planTitle} to ${request.clientName} and cancels their previous active assignment.',
            style: Styles.bodyMd,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: Text(
                'Cancel',
                style: Styles.labelLg.copyWith(
                  color: AppColors.onSurfaceVariant,
                ),
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
                context.read<CoachWorkspaceCubit>().acceptRequest(request.id);
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Assigned to ${request.clientName}'),
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              },
              child: Text(
                'Accept',
                style: Styles.labelLg.copyWith(color: AppColors.primary),
              ),
            ),
          ],
        );
      },
    );
  }

  void _confirmReject(BuildContext context, CoachPlanRequest request) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: AppColors.surfaceContainerLowest,
          title: Text('Reject this request?', style: Styles.titleLg),
          content: Text(
            '${request.clientName} will not be assigned ${request.planTitle}. This cannot be undone in the UI.',
            style: Styles.bodyMd,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: Text(
                'Cancel',
                style: Styles.labelLg.copyWith(
                  color: AppColors.onSurfaceVariant,
                ),
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
                context.read<CoachWorkspaceCubit>().rejectRequest(request.id);
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Request rejected'),
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              },
              child: Text(
                'Reject',
                style: Styles.labelLg.copyWith(color: AppColors.error),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: AppColors.primary, size: 22.sp),
        SizedBox(width: 12.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: Styles.labelSm.copyWith(letterSpacing: 0.6),
              ),
              Text(
                value,
                style: Styles.titleLg,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
