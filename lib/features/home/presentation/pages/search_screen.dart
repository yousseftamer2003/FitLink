import 'package:fitlink_user/core/helpers/extensions.dart';
import 'package:fitlink_user/core/router/routes.dart';
import 'package:fitlink_user/core/theme/app_colors.dart';
import 'package:fitlink_user/core/theme/styles.dart';
import 'package:fitlink_user/features/home/presentation/cubit/search_cubit.dart';
import 'package:fitlink_user/features/home/presentation/widgets/home_shared_widgets.dart';
import 'package:fitlink_user/features/home/presentation/widgets/top_rated_coach_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key, this.showBackButton = true});

  final bool showBackButton;

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  late final TextEditingController _controller;
  String? _selectedGoal;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(
      text: context.read<SearchCubit>().state.query,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: BlocBuilder<SearchCubit, SearchState>(
          builder: (context, state) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.all(16.w),
                  child: Row(
                    children: [
                      if (widget.showBackButton) ...[
                        IconButton(
                          onPressed: () => context.pop(),
                          icon: Icon(Icons.arrow_back_ios_new_rounded, size: 18.sp),
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(),
                        ),
                        SizedBox(width: 12.w),
                      ],
                      Expanded(
                        child: _ActiveSearchField(
                          controller: _controller,
                          autofocus: widget.showBackButton,
                          onChanged: context.read<SearchCubit>().setQuery,
                          onClear: () {
                            _controller.clear();
                            context.read<SearchCubit>().setQuery('');
                            setState(() {});
                          },
                          onSubmitted: (_) => _submit(context),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: ListView(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    children: [
                      Text(context.l10n.sePopularGoals, style: Styles.titleLg),
                      SizedBox(height: 16.h),
                      GoalChipWrap(
                        goals: [
                          context.l10n.seGoalBuildMuscle,
                          context.l10n.seGoalLoseWeight,
                          context.l10n.seGoalStayFit,
                          context.l10n.seGoalEndurance,
                          context.l10n.seGoalCalisthenics,
                          context.l10n.seGoalBoxing,
                        ],
                        selectedGoal: _selectedGoal,
                        onGoalSelected: (goal) {
                          setState(() => _selectedGoal = goal);
                          _controller.text = goal;
                          context.read<SearchCubit>().setQuery(goal);
                          _submit(context);
                        },
                      ),
                      SizedBox(height: 32.h),
                      Row(
                        children: [
                          Expanded(
                            child: Text(context.l10n.seRecentSearches, style: Styles.titleLg),
                          ),
                          if (state.recentSearches.isNotEmpty)
                            TextButton(
                              onPressed: context.read<SearchCubit>().clearRecentSearches,
                              child: Text(
                                context.l10n.seClearAll,
                                style: Styles.sectionAction.copyWith(fontSize: 16.sp),
                              ),
                            ),
                        ],
                      ),
                      SizedBox(height: 12.h),
                      if (state.recentSearches.isEmpty)
                        _EmptyRecentSearches()
                      else
                        ...state.recentSearches.map(
                          (term) => _RecentSearchTile(
                            term: term,
                            onTap: () {
                              _controller.text = term;
                              context.read<SearchCubit>().searchFromRecent(term);
                              context.pushNamed(Routes.searchResults);
                            },
                            onRemove: () =>
                                context.read<SearchCubit>().removeRecentSearch(term),
                          ),
                        ),
                      SizedBox(height: 32.h),
                      Text(context.l10n.seTrendingCoaches, style: Styles.titleLg),
                      SizedBox(height: 16.h),
                      if (state.results.isEmpty)
                        Text(
                          context.l10n.sePrompt,
                          style: Styles.bodyMd,
                        )
                      else
                        ...state.results.take(5).map(
                          (coach) => Padding(
                            padding: EdgeInsets.only(bottom: 12.h),
                            child: TopRatedCoachTile(
                              coach: coach,
                              onTap: () => context.openCoachProfile(coach.id),
                            ),
                          ),
                        ),
                      SizedBox(height: 24.h),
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

  void _submit(BuildContext context) {
    context.read<SearchCubit>().submitSearch();
    if (widget.showBackButton) {
      context.pushNamed(Routes.searchResults);
    } else {
      Navigator.of(context).pushNamed(Routes.searchResults);
    }
  }
}

class _ActiveSearchField extends StatelessWidget {
  const _ActiveSearchField({
    required this.controller,
    required this.onChanged,
    required this.onClear,
    required this.onSubmitted,
    this.autofocus = true,
  });

  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final VoidCallback onClear;
  final ValueChanged<String> onSubmitted;
  final bool autofocus;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<TextEditingValue>(
      valueListenable: controller,
      builder: (context, value, _) {
        return Container(
          height: 48.h,
          decoration: BoxDecoration(
            color: AppColors.surfaceContainer,
            borderRadius: BorderRadius.circular(999.r),
          ),
          child: Row(
            children: [
              SizedBox(width: 16.w),
              Icon(Icons.search_rounded, color: AppColors.outline, size: 20.sp),
              SizedBox(width: 8.w),
              Expanded(
                child: TextField(
                  controller: controller,
                  autofocus: autofocus,
                  onChanged: onChanged,
                  onSubmitted: onSubmitted,
                  style: Styles.bodyMd.copyWith(color: AppColors.onSurface),
                  decoration: InputDecoration(
                    hintText: context.l10n.seFieldHint,
                    hintStyle: Styles.searchHint,
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
              ),
              if (value.text.isNotEmpty)
                IconButton(
                  onPressed: onClear,
                  icon: Icon(Icons.close_rounded, size: 18.sp, color: AppColors.outline),
                )
              else
                SizedBox(width: 8.w),
            ],
          ),
        );
      },
    );
  }
}

class _RecentSearchTile extends StatelessWidget {
  const _RecentSearchTile({
    required this.term,
    required this.onTap,
    required this.onRemove,
  });

  final String term;
  final VoidCallback onTap;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8.h),
      child: Material(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(12.r),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12.r),
          child: Padding(
            padding: EdgeInsets.all(16.w),
            child: Row(
              children: [
                Icon(Icons.history_rounded, color: AppColors.outline, size: 20.sp),
                SizedBox(width: 16.w),
                Expanded(child: Text(term, style: Styles.bodyMd.copyWith(color: AppColors.onSurface))),
                Icon(Icons.north_west_rounded, color: AppColors.outlineVariant, size: 16.sp),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _EmptyRecentSearches extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Text(
        context.l10n.seRecentEmpty,
        style: Styles.bodyMd,
        textAlign: TextAlign.center,
      ),
    );
  }
}
