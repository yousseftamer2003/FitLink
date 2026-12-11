import 'package:fitlink_user/core/theme/app_colors.dart';
import 'package:fitlink_user/core/theme/styles.dart';
import 'package:fitlink_user/core/widgets/primary_button.dart';
import 'package:fitlink_user/features/coach_workspace/domain/models/coach_workspace_models.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fitlink_user/core/helpers/extensions.dart';
import 'package:fitlink_user/core/localization/labels.dart';

class CoachSurfaceCard extends StatelessWidget {
  const CoachSurfaceCard({
    super.key,
    required this.child,
    this.padding,
    this.onTap,
    this.color,
    this.borderColor,
  });

  final Widget child;
  final EdgeInsetsGeometry? padding;
  final VoidCallback? onTap;
  final Color? color;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(20.r);
    final content = Ink(
      padding: padding ?? EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: color ?? AppColors.surfaceContainerLowest,
        borderRadius: radius,
        border: Border.all(
          color: borderColor ?? AppColors.outlineVariant.withValues(alpha: 0.5),
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.onSurface.withValues(alpha: 0.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: child,
    );

    if (onTap == null) return content;

    return Material(
      color: Colors.transparent,
      child: InkWell(onTap: onTap, borderRadius: radius, child: content),
    );
  }
}

class CoachStatTile extends StatelessWidget {
  const CoachStatTile({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
    this.iconColor,
    this.onTap,
  });

  final IconData icon;
  final String label;
  final String value;
  final Color? iconColor;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final color = iconColor ?? AppColors.primary;
    return CoachSurfaceCard(
      onTap: onTap,
      padding: EdgeInsets.all(20.w),
      child: Row(
        children: [
          Container(
            width: 48.w,
            height: 48.w,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Icon(icon, color: color, size: 22.sp),
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: Styles.bodyMd),
                Text(value, style: Styles.headlineMd),
              ],
            ),
          ),
          if (onTap != null)
            Icon(
              Icons.chevron_right_rounded,
              color: AppColors.outline,
              size: 22.sp,
            ),
        ],
      ),
    );
  }
}

class CoachFilterChips<T> extends StatelessWidget {
  const CoachFilterChips({
    super.key,
    required this.options,
    required this.selected,
    required this.labelOf,
    required this.onSelected,
  });

  final List<T> options;
  final T selected;
  final String Function(T) labelOf;
  final ValueChanged<T> onSelected;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: options.map((option) {
          final isSelected = option == selected;
          return Padding(
            padding: EdgeInsets.only(right: 8.w),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () => onSelected(option),
                borderRadius: BorderRadius.circular(999.r),
                child: Semantics(
                  button: true,
                  selected: isSelected,
                  label: labelOf(option),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(minHeight: 48.h),
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 16.w,
                        vertical: 8.h,
                      ),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: isSelected
                            ? AppColors.primary
                            : AppColors.surfaceContainerHigh,
                        borderRadius: BorderRadius.circular(999.r),
                      ),
                      child: Text(
                        labelOf(option),
                        style: Styles.labelLg.copyWith(
                          color: isSelected
                              ? AppColors.onPrimary
                              : AppColors.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

class CoachEmptyState extends StatelessWidget {
  const CoachEmptyState({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    this.actionLabel,
    this.onAction,
  });

  final IconData icon;
  final String title;
  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 48.h),
      child: Column(
        children: [
          Container(
            width: 64.w,
            height: 64.w,
            decoration: BoxDecoration(
              color: AppColors.primaryContainer.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(16.r),
            ),
            child: Icon(icon, color: AppColors.primary, size: 28.sp),
          ),
          SizedBox(height: 16.h),
          Text(title, textAlign: TextAlign.center, style: Styles.titleLg),
          SizedBox(height: 8.h),
          Text(message, textAlign: TextAlign.center, style: Styles.bodyMd),
          if (actionLabel != null && onAction != null) ...[
            SizedBox(height: 24.h),
            PrimaryButton(label: actionLabel!, onPressed: onAction!),
          ],
        ],
      ),
    );
  }
}

class CoachPlanCard extends StatelessWidget {
  const CoachPlanCard({
    super.key,
    required this.plan,
    required this.onTap,
  });

  final CoachPlan plan;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final statusColor = switch (plan.status) {
      CoachPlanStatus.active => AppColors.primary,
      CoachPlanStatus.draft => AppColors.tertiary,
      CoachPlanStatus.archived => AppColors.outline,
    };

    return CoachSurfaceCard(
      onTap: onTap,
      padding: EdgeInsets.all(17.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(plan.title, style: Styles.coachHeadline),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: statusColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(999.r),
                ),
                child: Text(
                  plan.statusLabel(context.l10n),
                  style: Styles.labelSm.copyWith(color: statusColor),
                ),
              ),
            ],
          ),
          if (plan.goal != null) ...[
            SizedBox(height: 4.h),
            Text(plan.goal!, style: Styles.bodyMd),
          ],
          SizedBox(height: 12.h),
          Row(
            children: [
              Text(
                '\$${plan.price.toStringAsFixed(0)}',
                style: Styles.coachPrice,
              ),
              SizedBox(width: 16.w),
              Text(
                context.l10n.cwDays(plan.durationDays ?? '—'),
                style: Styles.labelSm,
              ),
              SizedBox(width: 16.w),
              Text(
                context.l10n.cwPlanMeta(
                plan.exercises.length,
                plan.meals.length,
              ),
                style: Styles.labelSm,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class CoachRequestCard extends StatelessWidget {
  const CoachRequestCard({
    super.key,
    required this.request,
    required this.onTap,
  });

  final CoachPlanRequest request;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final pending = request.status == CoachAssignmentStatus.pending;
    return CoachSurfaceCard(
      onTap: onTap,
      padding: EdgeInsets.all(17.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                pending
            ? context.l10n.cwNewRequest
            : request.status.label(context.l10n),
                style: Styles.labelSm.copyWith(
                  color: pending ? AppColors.primary : AppColors.outline,
                  letterSpacing: 0.6,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Spacer(),
              Text(request.requestedAtLabel, style: Styles.labelSm),
            ],
          ),
          SizedBox(height: 8.h),
          Text(request.planTitle, style: Styles.titleLg),
          SizedBox(height: 4.h),
          Text(
            context.l10n.hubCertLine(request.clientName, request.clientGoal ?? ''),
            style: Styles.bodyMd,
          ),
          if (request.clientNote != null) ...[
            SizedBox(height: 8.h),
            Text(
              request.clientNote!,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: Styles.bodyMd,
            ),
          ],
          SizedBox(height: 12.h),
          Text(
            '\$${request.planPrice.toStringAsFixed(0)}',
            style: Styles.coachPrice,
          ),
        ],
      ),
    );
  }
}

class CoachClientCard extends StatelessWidget {
  const CoachClientCard({super.key, required this.client});

  final CoachClient client;

  @override
  Widget build(BuildContext context) {
    return CoachSurfaceCard(
      padding: EdgeInsets.all(17.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 56.w,
                height: 56.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.surfaceContainer,
                  border: Border.all(color: AppColors.surfaceContainerHigh, width: 2),
                ),
                child: Icon(
                  Icons.person_rounded,
                  color: AppColors.onSurfaceVariant,
                  size: 26.sp,
                ),
              ),
              SizedBox(width: 16.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      client.name.isEmpty
                          ? context.l10n.commonClient
                          : client.name,
                      style: Styles.titleLg,
                    ),
                    Text(
                      client.planTitle.isEmpty
                          ? context.l10n.wsSubMonthlyCoaching
                          : client.planTitle,
                      style: Styles.bodyMd,
                    ),
                  ],
                ),
              ),
              Text(
                client.status == CoachAssignmentStatus.active
                    ? context.l10n.plansActive
                    : client.status.label(context.l10n),
                style: Styles.labelSm.copyWith(
                  color: client.status == CoachAssignmentStatus.active
                      ? AppColors.primary
                      : AppColors.onSurfaceVariant,
                ),
              ),
            ],
          ),
          SizedBox(height: 16.h),
          Row(
            children: [
              Expanded(
                child: _MiniStat(
                  label: context.l10n.cwPlanDay,
                  value: '${client.currentDay}/${client.durationDays}',
                ),
              ),
              SizedBox(width: 16.w),
              Expanded(
                child: _MiniStat(
                  label: context.l10n.cwGoal,
                  value: client.goal,
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          ClipRRect(
            borderRadius: BorderRadius.circular(999.r),
            child: LinearProgressIndicator(
              value: client.progress,
              minHeight: 8.h,
              backgroundColor: AppColors.surfaceVariant,
              color: AppColors.primaryContainer,
            ),
          ),
        ],
      ),
    );
  }
}

class _MiniStat extends StatelessWidget {
  const _MiniStat({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(12.w, 12.h, 12.w, 12.h),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: Styles.labelSm.copyWith(
              letterSpacing: 0.6,
              color: AppColors.outline,
            ),
          ),
          SizedBox(height: 2.h),
          Text(
            value,
            style: Styles.labelLg.copyWith(color: AppColors.onSurface),
          ),
        ],
      ),
    );
  }
}

class CoachSectionHeader extends StatelessWidget {
  const CoachSectionHeader({
    super.key,
    required this.title,
    this.actionLabel,
    this.onAction,
  });

  final String title;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Text(title, style: Styles.titleLg)),
        if (actionLabel != null && onAction != null)
          TextButton(
            onPressed: onAction,
            child: Text(actionLabel!, style: Styles.sectionAction),
          ),
      ],
    );
  }
}
