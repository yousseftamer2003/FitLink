import 'package:fitlink_user/core/helpers/extensions.dart';
import 'package:fitlink_user/core/theme/app_colors.dart';
import 'package:fitlink_user/core/theme/styles.dart';
import 'package:fitlink_user/core/widgets/app_image.dart';
import 'package:fitlink_user/core/widgets/async_state_views.dart';
import 'package:fitlink_user/core/widgets/primary_button.dart';
import 'package:fitlink_user/features/coach_profile/domain/models/coach_profile_model.dart';
import 'package:fitlink_user/features/coach_profile/domain/models/verification_status.dart';
import 'package:fitlink_user/features/coach_profile/presentation/cubit/coach_detail_cubit.dart';
import 'package:fitlink_user/features/coach_profile/presentation/widgets/coach_profile_widgets.dart';
import 'package:fitlink_user/features/plans/data/models/plan_models.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fitlink_user/l10n/generated/app_localizations.dart';
import 'package:fitlink_user/core/localization/specialization_names.dart';

class CoachProfileScreen extends StatelessWidget {
  const CoachProfileScreen({super.key, required this.coachId});

  final String coachId;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CoachDetailCubit, CoachDetailState>(
      listener: (context, state) {
        state.whenOrNull(
          success: (profile, raw, plans, isSubmitting, actionMessage, actionCode) {
            final message = actionCode?.resolve(context.l10n) ?? actionMessage;
            if (message != null) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(message),
                  behavior: SnackBarBehavior.floating,
                ),
              );
            }
          },
        );
      },
      builder: (context, state) {
        return state.when(
          initial: () => const Scaffold(body: AsyncLoadingView()),
          loading: () => const Scaffold(body: AsyncLoadingView()),
          failure: (message) => Scaffold(
            body: AsyncErrorView(
              message: message,
              onRetry: () => context.read<CoachDetailCubit>().load(coachId),
            ),
          ),
          success: (profile, raw, plans, isSubmitting, actionMessage, actionCode) {
            return Scaffold(
              backgroundColor: AppColors.background,
              body: Stack(
                children: [
                  CustomScrollView(
                    slivers: [
                      SliverToBoxAdapter(child: _ProfileHero(profile: profile)),
                      SliverPadding(
                        padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 200.h),
                        sliver: SliverList(
                          delegate: SliverChildListDelegate([
                            CoachProfileStatsRow(
                              rating: profile.rating,
                              clientCount: profile.clientCount,
                              experienceYears: profile.experienceYears,
                              reviewCount: profile.reviewCount,
                            ),
                            SizedBox(height: 24.h),
                            CoachProfileSection(
                              title: context.l10n.cpAbout,
                              child: Text(
                                profile.bio,
                                style: Styles.bodyMd.copyWith(height: 1.6),
                              ),
                            ),
                            SizedBox(height: 28.h),
                            CoachProfileSection(
                              title: context.l10n.cpSpecializations,
                              child: CoachSpecializationChips(
                                items: context.specializationLabels(profile.specializations),
                              ),
                            ),
                            SizedBox(height: 28.h),
                            CoachProfileSection(
                              title: context.l10n.cpExperience,
                              child: _ExperienceCard(profile: profile),
                            ),
                            SizedBox(height: 28.h),
                            CoachProfileSection(
                              title: context.l10n.cpCertifications,
                              child: CoachCertificationsList(
                                certifications: profile.certifications,
                              ),
                            ),
                            SizedBox(height: 28.h),
                            CoachProfileSection(
                              title: context.l10n.cpPlans,
                              child: plans.isEmpty
                                  ? Text(
                                      context.l10n.cpNoPublicPlans,
                                      style: Styles.bodyMd,
                                    )
                                  : Column(
                                      children: plans
                                          .map(
                                            (plan) => ListTile(
                                              contentPadding: EdgeInsets.zero,
                                              title: Text(plan.title),
                                              subtitle: Text(
                                                context.l10n.planPriceDuration(
                                                  '${(plan.price ?? 0).toStringAsFixed(0)} ${context.l10n.currencyEgp}',
                                                  plan.durationDays ?? 0,
                                                ),
                                              ),
                                              trailing: TextButton(
                                                onPressed: isSubmitting ||
                                                        _planActionDisabled(
                                                          plan.requestStatus,
                                                        )
                                                    ? null
                                                    : () => context
                                                        .read<
                                                            CoachDetailCubit>()
                                                        .subscribeToPlan(
                                                          plan.id,
                                                        ),
                                                child: Text(
                                                  _planActionLabel(
                                                    context.l10n,
                                                    plan.requestStatus,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          )
                                          .toList(),
                                    ),
                            ),
                            SizedBox(height: 28.h),
                            CoachProfileSection(
                              title: context.l10n.cpRateThisCoach,
                              child: _RateCoachSection(
                                savedRating: raw.userRating?.rating,
                                isSubmitting: isSubmitting,
                              ),
                            ),
                            SizedBox(height: 28.h),
                            CoachProfileSection(
                              title: context.l10n.cpPricing,
                              child: CoachMonthlyPriceCard(
                                monthlyPrice: profile.monthlyPrice,
                                hourlyPrice: profile.hourlyPrice,
                              ),
                            ),
                            SizedBox(height: 28.h),
                            CoachProfileSection(
                              title: context.l10n.cpTransformations,
                              child: CoachTransformationGallery(
                                transformations: profile.transformations,
                              ),
                            ),
                            SizedBox(height: 28.h),
                            // CoachProfileSection(
                            //   title: context.l10n.cpAvailability,
                            //   child: CoachAvailabilityGrid(
                            //     slots: profile.availability,
                            //   ),
                            // ),
                          ]),
                        ),
                      ),
                    ],
                  ),
                  const _ProfileTopBar(),
                  _ProfileBottomBar(profile: profile, plans: plans),
                ],
              ),
            );
          },
        );
      },
    );
  }
}

class _ProfileHero extends StatelessWidget {
  const _ProfileHero({required this.profile});

  final CoachProfileModel profile;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: kToolbarHeight + 8.h),
        Stack(
          clipBehavior: Clip.none,
          children: [
            _CoverImage(coverImageUrl: profile.coverImageUrl),
            Positioned(
              left: 16.w,
              bottom: -56.h,
              child: _ProfileAvatar(
                profile: profile,
                imageUrl: profile.profileImageUrl,
              ),
            ),
          ],
        ),
        SizedBox(height: 68.h),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(profile.name, style: Styles.headlineLgMobile),
                        SizedBox(height: 6.h),
                        Text(
                          profile.headline,
                          style: Styles.bodyLg.copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  CoachVerificationBadge(status: profile.verificationStatus),
                ],
              ),
              if (profile.verificationStatus == VerificationStatus.pending) ...[
                SizedBox(height: 10.h),
                Text(
                  context.l10n.cpAwaitingVerification,
                  style: Styles.labelSm.copyWith(color: AppColors.tertiary),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _CoverImage extends StatelessWidget {
  const _CoverImage({this.coverImageUrl});

  final String? coverImageUrl;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200.h,
      width: double.infinity,
      child: coverImageUrl != null
          ? AppImage(coverImageUrl!, fit: BoxFit.cover)
          : DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    AppColors.inverseSurface,
                    AppColors.primary.withValues(alpha: 0.65),
                  ],
                ),
              ),
              child: Center(
                child: Icon(
                  Icons.fitness_center_rounded,
                  size: 48.sp,
                  color: Colors.white.withValues(alpha: 0.2),
                ),
              ),
            ),
    );
  }
}

class _ProfileAvatar extends StatelessWidget {
  const _ProfileAvatar({required this.profile, this.imageUrl});

  final CoachProfileModel profile;
  final String? imageUrl;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: 112.w,
          height: 112.w,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.background,
            border: Border.all(color: AppColors.background, width: 4),
            boxShadow: [
              BoxShadow(
                color: AppColors.onSurface.withValues(alpha: 0.12),
                blurRadius: 15,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: ClipOval(
            child: imageUrl != null
                ? AppImage(imageUrl!, fit: BoxFit.cover)
                : ColoredBox(
                    color: AppColors.surfaceContainerHigh,
                    child: Icon(
                      Icons.person_rounded,
                      size: 48.sp,
                      color: AppColors.onSurfaceVariant.withValues(alpha: 0.45),
                    ),
                  ),
          ),
        ),
        if (profile.isVerified)
          Positioned(
            right: 4.w,
            bottom: 4.h,
            child: Container(
              width: 32.w,
              height: 32.w,
              decoration: BoxDecoration(
                color: AppColors.primaryContainer,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.background, width: 2),
              ),
              child: Icon(Icons.verified_rounded, color: AppColors.onPrimaryContainer, size: 18.sp),
            ),
          ),
      ],
    );
  }
}

class _RateCoachSection extends StatefulWidget {
  const _RateCoachSection({
    required this.savedRating,
    required this.isSubmitting,
  });

  final int? savedRating;
  final bool isSubmitting;

  @override
  State<_RateCoachSection> createState() => _RateCoachSectionState();
}

class _RateCoachSectionState extends State<_RateCoachSection> {
  int? _selectedRating;
  bool _hasChosen = false;

  @override
  void didUpdateWidget(covariant _RateCoachSection oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.savedRating != oldWidget.savedRating) {
      _hasChosen = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final selected = _selectedRating ?? widget.savedRating ?? 0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: List.generate(5, (index) {
            final value = index + 1;
            return IconButton(
              onPressed: widget.isSubmitting
                  ? null
                  : () => setState(() {
                      _selectedRating = value;
                      _hasChosen = true;
                    }),
              icon: Icon(
                value <= selected
                    ? Icons.star_rounded
                    : Icons.star_border_rounded,
                color: AppColors.tertiaryContainer,
              ),
            );
          }),
        ),
        SizedBox(height: 8.h),
        if (!_hasChosen)
          Text(
            context.l10n.cpRatingHint,
            style: Styles.bodyMd,
          )
        else ...[
          SizedBox(height: 4.h),
          PrimaryButton(
            label: widget.isSubmitting ? context.l10n.commonSubmitting : context.l10n.cpSubmitRating,
            enabled: !widget.isSubmitting,
            onPressed: () {
              final rating = _selectedRating;
              if (rating == null) return;
              context.read<CoachDetailCubit>().rate(rating: rating);
            },
          ),
        ],
      ],
    );
  }
}

class _ExperienceCard extends StatelessWidget {
  const _ExperienceCard({required this.profile});

  final CoachProfileModel profile;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.w),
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
              Icon(Icons.timeline_rounded, color: AppColors.primary, size: 20.sp),
              SizedBox(width: 8.w),
              Text(
                context.l10n.cpYearsCoaching(profile.experienceYears),
                style: Styles.textWeight600.copyWith(fontSize: 15.sp),
              ),
            ],
          ),
          SizedBox(height: 10.h),
          Text(profile.experienceSummary, style: Styles.bodyMd.copyWith(height: 1.55)),
        ],
      ),
    );
  }
}

class _ProfileTopBar extends StatelessWidget {
  const _ProfileTopBar();

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: Material(
        color: AppColors.background.withValues(alpha: 0.92),
        elevation: 0,
        child: SafeArea(
          bottom: false,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
            child: Row(
              children: [
                IconButton(
                  onPressed: () => context.pop(),
                  icon: Icon(Icons.arrow_back_ios_new_rounded, size: 18.sp, color: AppColors.primary),
                ),
                Expanded(
                  child: Text(
                    context.l10n.cpTitle,
                    style: Styles.titleLg,
                    textAlign: TextAlign.center,
                  ),
                ),
                IconButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(context.l10n.cpFavoritesUnavailable),
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                  },
                  icon: Icon(Icons.favorite_border_rounded, color: AppColors.primary, size: 22.sp),
                ),
                IconButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(context.l10n.cpSharingUnavailable),
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                  },
                  icon: Icon(Icons.ios_share_rounded, color: AppColors.primary, size: 22.sp),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ProfileBottomBar extends StatelessWidget {
  const _ProfileBottomBar({required this.profile, required this.plans});

  final CoachProfileModel profile;
  final List<TrainingPlanModel> plans;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CoachDetailCubit>();
    final state = context.watch<CoachDetailCubit>().state;
    final isSubmitting = state.maybeWhen(
      success: (_, __, ___, submitting, ____, _____) => submitting,
      orElse: () => false,
    );

    return Positioned(
      left: 0,
      right: 0,
      bottom: 0,
      child: Container(
        padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 16.h),
        decoration: BoxDecoration(
          color: AppColors.surfaceContainerLowest,
          border: Border(top: BorderSide(color: AppColors.outlineVariant.withValues(alpha: 0.5))),
          boxShadow: [
            BoxShadow(
              color: AppColors.onSurface.withValues(alpha: 0.06),
              blurRadius: 12,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: SafeArea(
          top: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (plans.isNotEmpty) ...[
                PrimaryButton(
                  label: isSubmitting ? context.l10n.commonSubmitting : context.l10n.cpBrowseReadyPlans,
                  enabled: !isSubmitting,
                  onPressed: () => _showPlanPicker(context, cubit, plans),
                  icon: Icons.menu_book_rounded,
                  backgroundColor: AppColors.secondary,
                ),
                SizedBox(height: 10.h),
              ],
              Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        '\$${profile.monthlyPrice.toInt()}/mo',
                        style: Styles.coachPrice.copyWith(fontSize: 22.sp),
                      ),
                      Text(
                        context.l10n.cpOnlineCoaching,
                        style: Styles.labelSm,
                      ),
                    ],
                  ),
                  SizedBox(width: 16.w),
                  Expanded(
                    child: PrimaryButton(
                      label: isSubmitting ? context.l10n.commonSubmitting : context.l10n.cpSubscribe,
                      enabled: !isSubmitting,
                      onPressed: cubit.subscribeMonthly,
                      icon: Icons.calendar_month_rounded,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

void _showPlanPicker(
  BuildContext context,
  CoachDetailCubit cubit,
  List<TrainingPlanModel> plans,
) {
  showModalBottomSheet<void>(
    context: context,
    backgroundColor: AppColors.surfaceContainerLowest,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
    ),
    builder: (sheetContext) {
      return SafeArea(
        child: Padding(
          padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 16.h),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(context.l10n.cpReadyMadePlans, style: Styles.titleLg),
              SizedBox(height: 8.h),
              Text(
                context.l10n.cpReadyPlansBody,
                style: Styles.bodyMd,
              ),
              SizedBox(height: 16.h),
              Flexible(
                child: ListView.separated(
                  shrinkWrap: true,
                  itemCount: plans.length,
                  separatorBuilder: (_, __) => Divider(color: AppColors.outlineVariant),
                  itemBuilder: (context, index) {
                    final plan = plans[index];
                    final disabled = _planActionDisabled(plan.requestStatus);
                    return ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(plan.title),
                      subtitle: Text(
                        context.l10n.planPriceDuration(
                          '${(plan.price ?? 0).toStringAsFixed(0)} ${context.l10n.currencyEgp}',
                          plan.durationDays ?? 0,
                        ),
                      ),
                      trailing: TextButton(
                        onPressed: disabled
                            ? null
                            : () {
                                Navigator.of(sheetContext).pop();
                                cubit.subscribeToPlan(plan.id);
                              },
                        child: Text(
                          _planActionLabel(
                            sheetContext.l10n,
                            plan.requestStatus,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}

String _planActionLabel(AppLocalizations l10n, String? requestStatus) {
  switch (requestStatus) {
    case 'pending':
      return l10n.statusPending;
    case 'active':
      return l10n.plansActive;
    case 'rejected':
      return l10n.statusRejected;
    default:
      return l10n.statusGetPlan;
  }
}

bool _planActionDisabled(String? requestStatus) {
  return requestStatus == 'pending' || requestStatus == 'active';
}
