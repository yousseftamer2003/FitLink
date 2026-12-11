import 'package:fitlink_user/core/theme/app_colors.dart';
import 'package:fitlink_user/core/theme/styles.dart';
import 'package:fitlink_user/features/home/domain/models/coach_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fitlink_user/core/helpers/extensions.dart';
import 'package:fitlink_user/core/localization/specialization_names.dart';

class TopRatedSection extends StatelessWidget {
  const TopRatedSection({
    super.key,
    required this.coaches,
    this.onCoachTap,
    this.onViewAll,
    this.maxVisible = 3,
  });

  final List<CoachModel> coaches;
  final ValueChanged<CoachModel>? onCoachTap;
  final VoidCallback? onViewAll;
  final int maxVisible;

  @override
  Widget build(BuildContext context) {
    if (coaches.isEmpty) return const SizedBox.shrink();

    final visible = coaches.take(maxVisible).toList();
    final leader = visible.first;
    final runnersUp =
        visible.length > 1 ? visible.sublist(1) : <CoachModel>[];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.l10n.trsSubtitle,
          style: Styles.labelSm.copyWith(color: AppColors.outline),
        ),
        SizedBox(height: 16.h),
        _LeaderCard(
          coach: leader,
          rank: 1,
          onTap: () => onCoachTap?.call(leader),
        ),
        if (runnersUp.isNotEmpty) ...[
          SizedBox(height: 12.h),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (var i = 0; i < runnersUp.length; i++) ...[
                  if (i > 0) SizedBox(width: 12.w),
                  Expanded(
                    child: _RunnerUpCard(
                      coach: runnersUp[i],
                      rank: i + 2,
                      onTap: () => onCoachTap?.call(runnersUp[i]),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ],
    );
  }
}

class _LeaderCard extends StatelessWidget {
  const _LeaderCard({
    required this.coach,
    required this.rank,
    this.onTap,
  });

  final CoachModel coach;
  final int rank;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20.r),
        child: Ink(
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerLowest,
            borderRadius: BorderRadius.circular(20.r),
            border: Border.all(
              color: AppColors.primary.withValues(alpha: 0.2),
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withValues(alpha: 0.08),
                blurRadius: 16,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.vertical(top: Radius.circular(19.r)),
                ),
                child: Row(
                  children: [
                    _RankBadge(rank: rank, isLeader: true),
                    SizedBox(width: 8.w),
                    Text(
                      context.l10n.trsTopPick,
                      style: Styles.textWeight600.copyWith(
                        fontSize: 13.sp,
                        color: AppColors.primary,
                      ),
                    ),
                    const Spacer(),
                    _RatingPill(
                      rating: coach.rating,
                      reviewCount: coach.reviewCount,
                      compact: false,
                    ),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.all(16.w),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _CoachAvatar(size: 72, isLeader: true),
                    SizedBox(width: 14.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(coach.name, style: Styles.coachName),
                          SizedBox(height: 4.h),
                          Text(
                            context.specializationJoined(coach.specialty),
                            style: Styles.coachSpecialty,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          SizedBox(height: 10.h),
                          Wrap(
                            spacing: 6.w,
                            runSpacing: 6.h,
                            children: [
                              if (coach.isVerified) _TrustChip(
            label: context.l10n.mccVerified,
            icon: Icons.verified_rounded,
          ),
                              if (coach.isTopRated) _TrustChip(
            label: context.l10n.mccTopRated,
            icon: Icons.emoji_events_rounded,
            isAccent: true,
          ),
                              _TrustChip(label: coach.serviceType, icon: Icons.language_rounded),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Divider(height: 1, color: AppColors.outlineVariant.withValues(alpha: 0.6)),
              Padding(
                padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 16.h),
                child: Row(
                  children: [
                    Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(text: '\$${coach.pricePerHour.toInt()}', style: Styles.coachPrice),
                          TextSpan(text: '/hr', style: Styles.coachPriceUnit),
                        ],
                      ),
                    ),
                    const Spacer(),
                    _QuickActionButton(
            label: context.l10n.trsViewCoach,
            onTap: onTap,
          ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RunnerUpCard extends StatelessWidget {
  const _RunnerUpCard({
    required this.coach,
    required this.rank,
    this.onTap,
  });

  final CoachModel coach;
  final int rank;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16.r),
        child: Ink(
          padding: EdgeInsets.all(12.w),
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerLowest,
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(color: AppColors.outlineVariant),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  _RankBadge(rank: rank),
                  const Spacer(),
                  _RatingPill(rating: coach.rating, reviewCount: coach.reviewCount, compact: true),
                ],
              ),
              SizedBox(height: 10.h),
              Row(
                children: [
                  _CoachAvatar(size: 44),
                  SizedBox(width: 10.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          coach.name,
                          style: Styles.textWeight600.copyWith(fontSize: 14.sp),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        SizedBox(height: 2.h),
                        Text(
                          context.specializationJoined(coach.specialty),
                          style: Styles.labelSm,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10.h),
              Text(
                '\$${coach.pricePerHour.toInt()}/hr',
                style: Styles.coachPrice.copyWith(fontSize: 15.sp),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RankBadge extends StatelessWidget {
  const _RankBadge({
    required this.rank,
    this.isLeader = false,
  });

  final int rank;
  final bool isLeader;

  @override
  Widget build(BuildContext context) {
    final size = isLeader ? 32.w : 30.w;
    final color = rank == 1
        ? AppColors.primary
        : rank == 2
            ? AppColors.secondary
            : AppColors.tertiary;

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color.withValues(alpha: isLeader ? 1 : 0.15),
        shape: BoxShape.circle,
      ),
      child: Center(
        child: Text(
          '#$rank',
          style: TextStyle(
            fontSize: 12.sp,
            fontWeight: FontWeight.w700,
            color: isLeader || rank == 1 ? AppColors.onPrimary : color,
          ),
        ),
      ),
    );
  }
}

class _RatingPill extends StatelessWidget {
  const _RatingPill({
    required this.rating,
    required this.reviewCount,
    required this.compact,
  });

  final double rating;
  final int reviewCount;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: AppColors.primaryContainer.withValues(alpha: 0.25),
        borderRadius: BorderRadius.circular(999.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.star_rounded, size: compact ? 14.sp : 16.sp, color: AppColors.tertiary),
          SizedBox(width: 3.w),
          Text(
            compact ? rating.toStringAsFixed(1) : '${rating.toStringAsFixed(1)} ($reviewCount)',
            style: TextStyle(
              fontSize: compact ? 12.sp : 13.sp,
              fontWeight: FontWeight.w600,
              color: AppColors.onSurface,
            ),
          ),
        ],
      ),
    );
  }
}

class _TrustChip extends StatelessWidget {
  const _TrustChip({
    required this.label,
    required this.icon,
    this.isAccent = false,
  });

  final String label;
  final IconData icon;
  final bool isAccent;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: isAccent
            ? AppColors.tertiaryContainer.withValues(alpha: 0.2)
            : AppColors.surfaceContainer,
        borderRadius: BorderRadius.circular(999.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 12.sp,
            color: isAccent ? AppColors.tertiary : AppColors.primary,
          ),
          SizedBox(width: 4.w),
          Text(
            label,
            style: TextStyle(
              fontSize: 11.sp,
              fontWeight: FontWeight.w500,
              color: isAccent ? AppColors.tertiary : AppColors.onSurfaceVariant,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

class _CoachAvatar extends StatelessWidget {
  const _CoachAvatar({required this.size, this.isLeader = false});

  final double size;
  final bool isLeader;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size.w,
      height: size.w,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.surfaceVariant,
        border: Border.all(
          color: isLeader ? AppColors.primary : AppColors.outlineVariant,
          width: isLeader ? 2 : 1,
        ),
      ),
      child: Icon(
        Icons.person_rounded,
        size: (size * 0.45).sp,
        color: AppColors.onSurfaceVariant.withValues(alpha: 0.45),
      ),
    );
  }
}

class _QuickActionButton extends StatelessWidget {
  const _QuickActionButton({required this.label, this.onTap});

  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12.r),
        child: Ink(
          padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 10.h),
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Text(label, style: Styles.labelLg.copyWith(fontSize: 13.sp)),
        ),
      ),
    );
  }
}
