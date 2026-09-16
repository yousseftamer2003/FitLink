import 'package:fitlink_user/core/helpers/extensions.dart';
import 'package:fitlink_user/core/theme/app_colors.dart';
import 'package:fitlink_user/core/theme/styles.dart';
import 'package:fitlink_user/core/widgets/async_state_views.dart';
import 'package:fitlink_user/core/widgets/primary_button.dart';
import 'package:fitlink_user/features/auth/domain/entities/specialization_entity.dart';
import 'package:fitlink_user/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:fitlink_user/features/home/domain/models/coaches_browse_filter.dart';
import 'package:fitlink_user/features/home/presentation/cubit/coaches_cubit.dart';
import 'package:fitlink_user/features/home/presentation/widgets/coaches_filter_chips.dart';
import 'package:fitlink_user/features/home/presentation/widgets/marketplace_coach_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CoachesScreen extends StatelessWidget {
  const CoachesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: BlocBuilder<AuthCubit, AuthState>(
          builder: (context, _) {
            final specializations = context.read<AuthCubit>().specializations;
            return BlocBuilder<CoachesCubit, CoachesState>(
              builder: (context, state) {
                final cubit = context.read<CoachesCubit>();
                if (state.isLoading && state.coaches.isEmpty) {
                  return const AsyncLoadingView();
                }
                if (state.errorMessage != null && state.coaches.isEmpty) {
                  return AsyncErrorView(
                    message: state.errorMessage!,
                    onRetry: cubit.load,
                  );
                }
                final selectedNames = specializations
                    .where(
                      (item) =>
                          state.selectedSpecializationIds.contains(item.id),
                    )
                    .map((item) => item.name)
                    .toList();
                final coaches = state.visibleCoaches(
                  specialtyNames: selectedNames,
                );

                return RefreshIndicator(
                  color: AppColors.primary,
                  onRefresh: cubit.refresh,
                  child: CustomScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    slivers: [
                      SliverToBoxAdapter(
                        child: Padding(
                          padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Find your coach',
                                style: Styles.sectionTitle,
                              ),
                              SizedBox(height: 8.h),
                              Text(
                                coaches.isEmpty
                                    ? 'No coaches match this filter yet.'
                                    : '${coaches.length} coaches ready to train you — tap a pitch that fits.',
                                style: Styles.bodyMd,
                              ),
                              SizedBox(height: 16.h),
                            ],
                          ),
                        ),
                      ),
                      SliverPersistentHeader(
                        pinned: true,
                        delegate: _FilterBarDelegate(
                          selected: state.filter,
                          onSelected: cubit.setFilter,
                          specializations: specializations,
                          selectedSpecializationIds:
                              state.selectedSpecializationIds,
                          onSpecializationToggled: cubit.toggleSpecialization,
                        ),
                      ),
                      if (coaches.isEmpty)
                        SliverToBoxAdapter(
                          child: _EmptyFilterState(onReset: cubit.resetFilters),
                        )
                      else
                        SliverPadding(
                          padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 24.h),
                          sliver: SliverList.separated(
                            itemCount: coaches.length,
                            separatorBuilder: (context, index) =>
                                SizedBox(height: 16.h),
                            itemBuilder: (context, index) {
                              final coach = coaches[index];
                              return MarketplaceCoachCard(
                                coach: coach,
                                isFavorite: state.isFavorite(coach.id),
                                onTap: () =>
                                    context.openCoachProfile(coach.id),
                                onFavorite: () =>
                                    cubit.toggleFavorite(coach.id),
                              );
                            },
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
}

class _EmptyFilterState extends StatelessWidget {
  const _EmptyFilterState({required this.onReset});

  final VoidCallback onReset;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 48.h),
      child: Column(
        children: [
          Icon(
            Icons.search_off_rounded,
            size: 40.sp,
            color: AppColors.primary,
          ),
          SizedBox(height: 16.h),
          Text(
            'No coaches in this filter',
            textAlign: TextAlign.center,
            style: Styles.titleLg,
          ),
          SizedBox(height: 8.h),
          Text(
            'Try another specialty, or browse everyone and save the coaches whose pitch stands out.',
            textAlign: TextAlign.center,
            style: Styles.bodyMd,
          ),
          SizedBox(height: 24.h),
          PrimaryButton(label: 'Show all coaches', onPressed: onReset),
        ],
      ),
    );
  }
}

class _FilterBarDelegate extends SliverPersistentHeaderDelegate {
  _FilterBarDelegate({
    required this.selected,
    required this.onSelected,
    required this.specializations,
    required this.selectedSpecializationIds,
    required this.onSpecializationToggled,
  });

  final CoachesBrowseFilter selected;
  final ValueChanged<CoachesBrowseFilter> onSelected;
  final List<SpecializationEntity> specializations;
  final Set<int> selectedSpecializationIds;
  final ValueChanged<int> onSpecializationToggled;

  @override
  double get minExtent => 64.h;

  @override
  double get maxExtent => 64.h;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return ColoredBox(
      color: AppColors.background,
      child: Align(
        alignment: Alignment.centerLeft,
        child: CoachesFilterChips(
          selected: selected,
          onSelected: onSelected,
          specializations: specializations,
          selectedSpecializationIds: selectedSpecializationIds,
          onSpecializationToggled: onSpecializationToggled,
        ),
      ),
    );
  }

  @override
  bool shouldRebuild(covariant _FilterBarDelegate oldDelegate) {
    return selected != oldDelegate.selected ||
        specializations != oldDelegate.specializations ||
        selectedSpecializationIds != oldDelegate.selectedSpecializationIds;
  }
}
