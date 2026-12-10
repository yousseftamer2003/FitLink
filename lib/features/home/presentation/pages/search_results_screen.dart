import 'package:fitlink_user/core/helpers/extensions.dart';
import 'package:fitlink_user/core/theme/app_colors.dart';
import 'package:fitlink_user/core/theme/styles.dart';
import 'package:fitlink_user/core/widgets/async_state_views.dart';
import 'package:fitlink_user/features/home/presentation/cubit/search_cubit.dart';
import 'package:fitlink_user/features/home/presentation/widgets/coach_result_card.dart';
import 'package:fitlink_user/features/home/presentation/widgets/home_shared_widgets.dart';
import 'package:fitlink_user/features/home/presentation/widgets/specialization_picker_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SearchResultsScreen extends StatefulWidget {
  const SearchResultsScreen({super.key});

  @override
  State<SearchResultsScreen> createState() => _SearchResultsScreenState();
}

class _SearchResultsScreenState extends State<SearchResultsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final cubit = context.read<SearchCubit>();
      if (!cubit.state.isSearching && cubit.state.results.isEmpty) {
        cubit.submitSearch();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: BlocBuilder<SearchCubit, SearchState>(
          builder: (context, state) {
            if (state.isLoading && state.results.isEmpty) {
              return const AsyncLoadingView();
            }
            if (state.errorMessage != null && state.results.isEmpty) {
              return AsyncErrorView(
                message: state.errorMessage!,
                onRetry: () => context.read<SearchCubit>().submitSearch(),
              );
            }
            final results = state.results;
            final count = results.length;

            return CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            IconButton(
                              onPressed: () => context.pop(),
                              icon: Icon(Icons.arrow_back_ios_new_rounded, size: 18.sp),
                              padding: EdgeInsets.zero,
                              constraints: const BoxConstraints(),
                            ),
                            SizedBox(width: 8.w),
                            Container(
                              width: 32.w,
                              height: 32.w,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: AppColors.surfaceContainerHigh,
                                border: Border.all(color: AppColors.primary),
                              ),
                              child: Icon(Icons.person_rounded, size: 18.sp, color: AppColors.primary),
                            ),
                            SizedBox(width: 8.w),
                            Text('FitLink', style: Styles.brandLabel.copyWith(fontSize: 20.sp)),
                            const Spacer(),
                            _FilterIconButton(
                              filterCount: state.activeFilters.length,
                            ),
                          ],
                        ),
                        SizedBox(height: 20.h),
                        Text(
                  context.l10n.srCoachesFound(count),
                  style: Styles.resultsCount,
                ),
                        SizedBox(height: 8.h),
                        Text(
                          context.l10n.srSubtitle,
                          style: Styles.resultsSubtitle,
                        ),
                        SizedBox(height: 16.h),
                        FilterChipRow(
                          filters: state.activeFilters,
                          onRemove: context.read<SearchCubit>().removeFilter,
                        ),
                        SizedBox(height: 20.h),
                      ],
                    ),
                  ),
                ),
                if (results.isEmpty)
                  SliverToBoxAdapter(
                    child: AsyncEmptyView(message: context.l10n.srEmpty),
                  )
                else
                  SliverPadding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  sliver: SliverList.separated(
                    itemCount: results.length,
                    separatorBuilder: (context, index) => SizedBox(height: 24.h),
                    itemBuilder: (context, index) {
                      final coach = results[index];
                      return CoachResultCard(
                        coach: coach,
                        onViewProfile: () => context.openCoachProfile(coach.id),
                      );
                    },
                  ),
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(16.w, 24.h, 16.w, 32.h),
                    child: state.meta.hasMore
                        ? OutlinedButton(
                      onPressed: state.isLoadingMore
                          ? null
                          : () => context.read<SearchCubit>().loadMore(),
                      style: OutlinedButton.styleFrom(
                        minimumSize: Size(double.infinity, 52.h),
                        side: BorderSide(color: AppColors.primary.withValues(alpha: 0.4)),
                        backgroundColor: AppColors.primaryContainer.withValues(alpha: 0.15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                      ),
                      child: Text(
                        state.isLoadingMore
                        ? context.l10n.srLoading
                        : context.l10n.srLoadMore,
                        style: Styles.textWeight600.copyWith(color: AppColors.primary),
                      ),
                    )
                        : const SizedBox.shrink(),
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

Future<void> _openSpecialtyFilter(BuildContext context) async {
  final cubit = context.read<SearchCubit>();
  await cubit.loadSpecializations();
  if (!context.mounted) return;
  final specializations = cubit.state.specializations;
  if (specializations.isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(context.l10n.srSpecialtiesUnavailable),
        behavior: SnackBarBehavior.floating,
      ),
    );
    return;
  }
  final current = cubit.state.activeFilters;
  final initiallySelected = specializations
      .where((item) => current.contains(item.name))
      .map((item) => item.id)
      .toSet();
  final selected = await showSpecializationPicker(
    context: context,
    specializations: specializations,
    initiallySelected: initiallySelected,
  );
  if (!context.mounted || selected == null) return;
  cubit.searchBySpecializations(selected);
}

class _FilterIconButton extends StatelessWidget {
  const _FilterIconButton({required this.filterCount});

  final int filterCount;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () => _openSpecialtyFilter(context),
            borderRadius: BorderRadius.circular(12.r),
            child: Container(
              width: 44.w,
              height: 44.w,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(color: AppColors.outlineVariant),
                color: AppColors.surfaceContainerLowest,
              ),
              child: Icon(Icons.tune_rounded, size: 22.sp),
            ),
          ),
        ),
        if (filterCount > 0)
          Positioned(
            top: -4.h,
            right: -4.w,
            child: Container(
              width: 18.w,
              height: 18.w,
              decoration: const BoxDecoration(
                color: AppColors.tertiaryContainer,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  '$filterCount',
                  style: TextStyle(
                    fontSize: 10.sp,
                    fontWeight: FontWeight.w700,
                    color: AppColors.onTertiaryContainer,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
