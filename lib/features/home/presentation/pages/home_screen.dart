import 'package:fitlink_user/core/helpers/extensions.dart';
import 'package:fitlink_user/core/router/routes.dart';
import 'package:fitlink_user/core/theme/app_colors.dart';
import 'package:fitlink_user/core/theme/styles.dart';
import 'package:fitlink_user/core/widgets/async_state_views.dart';
import 'package:fitlink_user/core/widgets/band_header.dart';
import 'package:fitlink_user/features/auth/domain/entities/specialization_entity.dart';
import 'package:fitlink_user/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:fitlink_user/features/home/presentation/constants/home_assets.dart';
import 'package:fitlink_user/features/home/presentation/cubit/home_cubit.dart';
import 'package:fitlink_user/features/home/presentation/widgets/category_grid.dart';
import 'package:fitlink_user/features/home/presentation/widgets/featured_coach_card.dart';
import 'package:fitlink_user/features/home/presentation/widgets/home_search_bar.dart';
import 'package:fitlink_user/features/home/presentation/widgets/home_shared_widgets.dart';
import 'package:fitlink_user/features/home/presentation/widgets/promo_banner_card.dart';
import 'package:fitlink_user/features/home/presentation/widgets/specialization_picker_sheet.dart';
import 'package:fitlink_user/features/home/presentation/widgets/specialization_visuals.dart';
import 'package:fitlink_user/features/home/presentation/widgets/top_rated_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fitlink_user/features/home/domain/models/fitness_category.dart';
import 'package:fitlink_user/features/home/presentation/cubit/search_cubit.dart';
import 'package:fitlink_user/features/notifications/presentation/cubit/notifications_cubit.dart';
import 'package:fitlink_user/features/notifications/presentation/cubit/notifications_state.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fitlink_user/core/localization/specialization_names.dart';
import 'package:fitlink_user/core/widgets/app_snackbar.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: BlocBuilder<HomeCubit, HomeState>(
          builder: (context, state) {
            return state.when(
              initial: () => const AsyncLoadingView(),
              loading: () => const AsyncLoadingView(),
              failure: (message) => AsyncErrorView(
                message: message,
                onRetry: () => context.read<HomeCubit>().load(),
              ),
              success: (
                userName,
                photoUrl,
                goal,
                activeCoachesCount,
                activePlansCount,
                coaches,
                today,
              ) {
                final featured = coaches.take(6).toList();
                final topRated = coaches.where((c) => c.isTopRated).toList();
                return RefreshIndicator(
                  onRefresh: () => context.read<HomeCubit>().load(),
                  child: CustomScrollView(
                    slivers: [
                      SliverToBoxAdapter(
                        child: BandHeader(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              _HomeHeader(userName: userName),
                              Padding(
                                padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 0),
                                child: HomeSearchBar(
                                  onTap: () => _openSearch(context),
                                  onBand: true,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      SliverPadding(
                        padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 24.h),
                        sliver: SliverList(
                          delegate: SliverChildListDelegate([
                            if (today != null) ...[
                              _TodayPlanCard(
                                title: today.plan?.title ?? context.l10n.homeTodayPlan,
                                dayNumber: today.dayNumber,
                                meals: today.meals.length,
                                exercises: today.exercises.length,
                                onTap: () => context.pushNamed(Routes.userPlans),
                              ),
                              SizedBox(height: 24.h),
                            ],
                            const PromoBannerCard(),
                            SizedBox(height: 24.h),
                            MarketplaceStatsStrip(
                              coachesCount: activeCoachesCount,
                              plansCount: activePlansCount,
                              dark: true,
                            ),
                            SizedBox(height: 32.h),
                            SectionHeader(
                              title: context.l10n.homeBrowseBySpecialty,
                              actionLabel: context.l10n.homeSeeAll,
                              onAction: () => _openSpecialtyPicker(context),
                            ),
                            SizedBox(height: 16.h),
                            BlocBuilder<AuthCubit, AuthState>(
                              builder: (context, authState) {
                                final specializations =
                                    context.read<AuthCubit>().specializations;
                                final loading = authState.maybeWhen(
                                  specializationsLoading: () => true,
                                  orElse: () => false,
                                );
                                if (loading && specializations.isEmpty) {
                                  return Padding(
                                    padding: EdgeInsets.symmetric(
                                      vertical: 24.h,
                                    ),
                                    child: const Center(
                                      child: CircularProgressIndicator(),
                                    ),
                                  );
                                }
                                if (specializations.isEmpty) {
                                  return TextButton(
                                    onPressed: () => context
                                        .read<AuthCubit>()
                                        .loadSpecializations(),
                                    child: Text(
                                      context.l10n.homeSpecialtiesError,
                                      style: Styles.bodyMd.copyWith(
                                        color: AppColors.primary,
                                      ),
                                    ),
                                  );
                                }
                                return CategoryGrid(
                                  categories: [
                                    for (var i = 0;
                                        i < specializations.length;
                                        i++)
                                      SpecializationVisuals.toCategory(
                                        specializations[i],
                                        index: i,
                                        displayName: context
                                            .specializationLabel(
                                              specializations[i],
                                            ),
                                      ),
                                  ],
                                  onCategoryTap: (category) =>
                                      _onCategoryTap(context, category),
                                );
                              },
                            ),
                            SizedBox(height: 32.h),
                            SectionHeader(
                              title: context.l10n.homeFeaturedCoaches,
                              actionLabel: context.l10n.homeSeeAll,
                              onAction: () => _openSearchResults(context),
                            ),
                            SizedBox(height: 16.h),
                            if (featured.isEmpty)
                              AsyncEmptyView(
                                message: context.l10n.homeNoCoaches,
                              )
                            else
                              SizedBox(
                                height: 380.h,
                                child: ListView.separated(
                                  scrollDirection: Axis.horizontal,
                                  itemCount: featured.length,
                                  separatorBuilder: (context, index) =>
                                      SizedBox(width: 12.w),
                                  itemBuilder: (context, index) {
                                    final coach = featured[index];
                                    return FeaturedCoachCard(
                                      coach: coach,
                                      onTap: () =>
                                          context.openCoachProfile(coach.id),
                                      onBook: () =>
                                          context.openCoachProfile(coach.id),
                                    );
                                  },
                                ),
                              ),
                            SizedBox(height: 32.h),
                            SectionHeader(
                              title: context.l10n.homeTopRated,
                              actionLabel: context.l10n.homeSeeAll,
                              onAction: () => _openSearchResults(context),
                            ),
                            SizedBox(height: 8.h),
                            TopRatedSection(
                              coaches: topRated.isEmpty ? featured : topRated,
                              onCoachTap: (coach) =>
                                  context.openCoachProfile(coach.id),
                              onViewAll: () => _openSearchResults(context),
                            ),
                            SizedBox(height: 16.h),
                          ]),
                        ),
                      ),
                    ],
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }

  void _onCategoryTap(BuildContext context, FitnessCategory category) {
    final specializations = context.read<AuthCubit>().specializations;
    final match = specializations.where(
      (item) => item.id.toString() == category.id || item.name == category.name,
    );
    if (match.isEmpty) return;
    _applySpecialties(context, [match.first]);
  }

  Future<void> _openSpecialtyPicker(BuildContext context) async {
    final specializations = context.read<AuthCubit>().specializations;
    if (specializations.isEmpty) {
      await context.read<AuthCubit>().loadSpecializations();
      if (!context.mounted) return;
    }
    final latest = context.read<AuthCubit>().specializations;
    if (latest.isEmpty) {AppSnackbar.error(context, context.l10n.homeSpecialtiesUnavailable);;
      return;
    }
    final selected = await showSpecializationPicker(
      context: context,
      specializations: latest,
    );
    if (!context.mounted || selected == null || selected.isEmpty) return;
    _applySpecialties(context, selected);
  }

  void _applySpecialties(
    BuildContext context,
    List<SpecializationEntity> selected,
  ) {
    context.read<SearchCubit>().searchBySpecializations(selected);
    Navigator.of(context).pushNamed(Routes.searchResults, arguments: selected);
  }

  void _openSearch(BuildContext context) {
    Navigator.of(context).pushNamed(Routes.search);
  }

  void _openSearchResults(BuildContext context) {
    Navigator.of(context).pushNamed(Routes.searchResults);
  }
}

class _TodayPlanCard extends StatelessWidget {
  const _TodayPlanCard({
    required this.title,
    required this.dayNumber,
    required this.meals,
    required this.exercises,
    required this.onTap,
  });

  final String title;
  final int dayNumber;
  final int meals;
  final int exercises;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16.r),
        child: Ink(
          padding: EdgeInsets.all(16.w),
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerLowest,
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(color: AppColors.primary.withValues(alpha: 0.2)),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.l10n.homeTodayDay(dayNumber),
                      style: Styles.labelSm,
                    ),
                    SizedBox(height: 4.h),
                    Text(title, style: Styles.titleLg),
                    SizedBox(height: 4.h),
                    Text(
                      context.l10n.homeMealsExercises(meals, exercises),
                      style: Styles.bodyMd,
                    ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right_rounded, color: AppColors.primary),
            ],
          ),
        ),
      ),
    );
  }
}

class _HomeHeader extends StatelessWidget {
  const _HomeHeader({required this.userName});

  final String userName;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 16.h),
      child: Row(
        children: [
          Container(
            width: 40.w,
            height: 40.w,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 2),
              color: Colors.white.withValues(alpha: 0.18),
            ),
            child: Icon(
              Icons.person_rounded,
              color: AppColors.onBand,
              size: 22.sp,
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.l10n.homeGoodMorning,
                  style: Styles.homeGreeting.copyWith(
                    color: AppColors.onBandMuted,
                  ),
                ),
                Text(
                  userName,
                  style: Styles.homeUserName.copyWith(color: AppColors.onBand),
                ),
              ],
            ),
          ),
          BlocBuilder<NotificationsCubit, NotificationsState>(
            builder: (context, state) {
              final unread = state.unreadCount;
              return Semantics(
                button: true,
                label: unread > 0
                    ? context.l10n.chNotificationsUnread(unread)
                    : context.l10n.commonNotifications,
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: () => context.openNotifications(),
                    borderRadius: BorderRadius.circular(999.r),
                    child: SizedBox(
                      width: 48.w,
                      height: 48.w,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          SvgPicture.asset(
                            HomeAssets.notifications,
                            width: 22.w,
                            height: 22.w,
                            colorFilter: const ColorFilter.mode(
                              AppColors.onBand,
                              BlendMode.srcIn,
                            ),
                          ),
                          if (unread > 0)
                            Positioned(
                              top: 10.h,
                              right: 10.w,
                              child: Container(
                                width: 8.w,
                                height: 8.w,
                                decoration: const BoxDecoration(
                                  color: AppColors.accentMint,
                                  shape: BoxShape.circle,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
