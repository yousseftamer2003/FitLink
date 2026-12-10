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
import 'package:fitlink_user/core/helpers/extensions.dart';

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
              return Center(child: Text(context.l10n.crNotFound));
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
                          context.l10n.crDetails,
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
                              label: context.l10n.crPlanLabel,
                              value: request.planTitle,
                            ),
                            SizedBox(height: 16.h),
                            _DetailRow(
                              icon: Icons.payments_outlined,
                              label: context.l10n.wsSubPrice,
                              value: '\$${request.planPrice.toStringAsFixed(0)}',
                            ),
                            SizedBox(height: 16.h),
                            _DetailRow(
                              icon: Icons.person_outline_rounded,
                              label: context.l10n.wsSubClient,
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
                                Text(context.l10n.crTheBrief, style: Styles.titleLg),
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
                              context.l10n.wsSubGoal(request.clientGoal),
                              style: Styles.bodyMd.copyWith(
                                color: AppColors.onSurface,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            SizedBox(height: 8.h),
                            Text(
                              request.clientNote ??
                                  context.l10n.crAcceptHint,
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
                              context.l10n.commonReject,
                              style: Styles.labelLg.copyWith(
                                color: AppColors.error,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 12.w),
                        Expanded(
                          child: PrimaryButton(
                            label: context.l10n.commonAccept,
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
          title: Text(context.l10n.crAcceptTitle, style: Styles.titleLg),
          content: Text(
            'This assigns ${request.planTitle} to ${request.clientName} and cancels their previous active assignment.',
            style: Styles.bodyMd,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: Text(
                context.l10n.commonCancel,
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
                    content: Text(context.l10n.crAssignedTo(request.clientName)),
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              },
              child: Text(
                context.l10n.commonAccept,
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
          title: Text(context.l10n.crRejectTitle, style: Styles.titleLg),
          content: Text(
            '${request.clientName} will not be assigned ${request.planTitle}. This cannot be undone in the UI.',
            style: Styles.bodyMd,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: Text(
                context.l10n.commonCancel,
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
                  SnackBar(
                    content: Text(context.l10n.crRejected),
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              },
              child: Text(
                context.l10n.commonReject,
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
