import 'package:fitlink_user/core/helpers/extensions.dart';
import 'package:fitlink_user/core/router/routes.dart';
import 'package:fitlink_user/core/theme/app_colors.dart';
import 'package:fitlink_user/core/theme/styles.dart';
import 'package:fitlink_user/core/widgets/primary_button.dart';
import 'package:fitlink_user/features/home/presentation/cubit/search_cubit.dart';
import 'package:fitlink_user/features/home/presentation/widgets/home_bottom_nav_bar.dart';
import 'package:fitlink_user/features/home/presentation/widgets/home_shared_widgets.dart';
import 'package:fitlink_user/features/home/presentation/widgets/top_rated_coach_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({
    super.key,
    this.showBackButton = true,
    this.onBrowseCoaches,
  });

  final bool showBackButton;

  /// Switches the shell to the coaches tab when the search screen is a tab
  /// itself. When null (the screen was pushed as its own route) the empty
  /// state opens the coaches tab through the home route.
  final VoidCallback? onBrowseCoaches;

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  late final TextEditingController _controller;
  String? _selectedGoalLabel;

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
            final goals = _goals(context);
            final recentSearches = state.recentSearches;
            final trending = state.results.take(5).toList();
            final hasRecentSearches = recentSearches.isNotEmpty;
            final hasTrending = trending.isNotEmpty;
            final isEmpty = !hasRecentSearches && !hasTrending;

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
                          icon: Icon(
                            Icons.arrow_back_ios_new_rounded,
                            size: 18.sp,
                          ),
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
                  child: isEmpty
                      ? _EmptySearchBody(
                          goals: goals,
                          selectedGoalLabel: _selectedGoalLabel,
                          onGoalSelected: (goal) =>
                              _onGoalSelected(context, goal),
                          onBrowseCoaches: () => _browseCoaches(context),
                        )
                      : ListView(
                          padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 24.h),
                          children: [
                            if (goals.isNotEmpty) ...[
                              _SectionTitle(text: context.l10n.sePopularGoals),
                              GoalChipWrap(
                                goals: goals.map((goal) => goal.label).toList(),
                                selectedGoal: _selectedGoalLabel,
                                onGoalSelected: (label) => _onGoalSelected(
                                  context,
                                  goals.firstWhere(
                                    (goal) => goal.label == label,
                                  ),
                                ),
                              ),
                              SizedBox(height: 28.h),
                            ],
                            if (hasRecentSearches) ...[
                              _SectionTitle(
                                text: context.l10n.seRecentSearches,
                                action: TextButton(
                                  onPressed: context
                                      .read<SearchCubit>()
                                      .clearRecentSearches,
                                  style: TextButton.styleFrom(
                                    padding: EdgeInsets.zero,
                                    minimumSize: Size.zero,
                                    tapTargetSize:
                                        MaterialTapTargetSize.shrinkWrap,
                                  ),
                                  child: Text(
                                    context.l10n.seClearAll,
                                    style: Styles.sectionAction.copyWith(
                                      fontSize: 14.sp,
                                    ),
                                  ),
                                ),
                              ),
                              ...recentSearches.map(
                                (term) => Padding(
                                  padding: EdgeInsets.only(bottom: 8.h),
                                  child: _RecentSearchTile(
                                    term: term,
                                    onTap: () {
                                      _controller.text = term;
                                      context
                                          .read<SearchCubit>()
                                          .searchFromRecent(term);
                                      context.pushNamed(Routes.searchResults);
                                    },
                                    onRemove: () => context
                                        .read<SearchCubit>()
                                        .removeRecentSearch(term),
                                  ),
                                ),
                              ),
                              SizedBox(height: 20.h),
                            ],
                            if (hasTrending) ...[
                              _SectionTitle(
                                text: context.l10n.seTrendingCoaches,
                              ),
                              ...trending.map(
                                (coach) => Padding(
                                  padding: EdgeInsets.only(bottom: 12.h),
                                  child: TopRatedCoachTile(
                                    coach: coach,
                                    onTap: () =>
                                        context.openCoachProfile(coach.id),
                                  ),
                                ),
                              ),
                            ],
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

  void _onGoalSelected(BuildContext context, _GoalChip goal) {
    setState(() => _selectedGoalLabel = goal.label);
    _controller.text = goal.label;
    context.read<SearchCubit>().setQuery(goal.label);
    _submit(context);
  }

  void _browseCoaches(BuildContext context) {
    final handler = widget.onBrowseCoaches;
    if (handler != null) {
      handler();
      return;
    }
    context.pushNamedAndRemoveUntil(Routes.home, arguments: HomeTab.coaches);
  }

  void _submit(BuildContext context) {
    context.read<SearchCubit>().submitSearch();
    if (widget.showBackButton) {
      context.pushNamed(Routes.searchResults);
    } else {
      Navigator.of(context).pushNamed(Routes.searchResults);
    }
  }

  /// The popular goals, shown in the app language.
  List<_GoalChip> _goals(BuildContext context) {
    final l10n = context.l10n;
    return [
      _GoalChip(label: l10n.seGoalBuildMuscle),
      _GoalChip(label: l10n.seGoalLoseWeight),
      _GoalChip(label: l10n.seGoalStayFit),
      _GoalChip(label: l10n.seGoalEndurance),
      _GoalChip(label: l10n.seGoalCalisthenics),
      _GoalChip(label: l10n.seGoalBoxing),
    ];
  }
}

class _GoalChip {
  const _GoalChip({required this.label});

  final String label;
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.text, this.action});

  final String text;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: Row(
        children: [
          Expanded(child: Text(text, style: Styles.titleLg)),
          if (action != null) action!,
        ],
      ),
    );
  }
}

/// The whole body when there is nothing to search from yet: the goals on top,
/// then one designed block instead of empty section headings.
class _EmptySearchBody extends StatelessWidget {
  const _EmptySearchBody({
    required this.goals,
    required this.selectedGoalLabel,
    required this.onGoalSelected,
    required this.onBrowseCoaches,
  });

  final List<_GoalChip> goals;
  final String? selectedGoalLabel;
  final ValueChanged<_GoalChip> onGoalSelected;
  final VoidCallback onBrowseCoaches;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (goals.isNotEmpty)
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _SectionTitle(text: context.l10n.sePopularGoals),
                GoalChipWrap(
                  goals: goals.map((goal) => goal.label).toList(),
                  selectedGoal: selectedGoalLabel,
                  onGoalSelected: (label) => onGoalSelected(
                    goals.firstWhere((goal) => goal.label == label),
                  ),
                ),
              ],
            ),
          ),
        Expanded(
          child: Center(
            child: SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 24.h),
              child: _SearchEmptyCard(onBrowseCoaches: onBrowseCoaches),
            ),
          ),
        ),
      ],
    );
  }
}

class _SearchEmptyCard extends StatelessWidget {
  const _SearchEmptyCard({required this.onBrowseCoaches});

  final VoidCallback onBrowseCoaches;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(24.w, 28.h, 24.w, 24.h),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(24.r),
        border: Border.all(
          color: AppColors.outlineVariant.withValues(alpha: 0.45),
        ),
      ),
      child: Column(
        children: [
          _EmptySearchArt(),
          SizedBox(height: 20.h),
          Text(
            context.l10n.seEmptyTitle,
            textAlign: TextAlign.center,
            style: Styles.titleLg,
          ),
          SizedBox(height: 8.h),
          Text(
            context.l10n.seEmptyBody,
            textAlign: TextAlign.center,
            style: Styles.bodyMd,
          ),
          SizedBox(height: 24.h),
          PrimaryButton(
            label: context.l10n.seBrowseCoaches,
            icon: Icons.arrow_forward_rounded,
            onPressed: onBrowseCoaches,
          ),
        ],
      ),
    );
  }
}

/// Soft layered rings with a search mark in the middle — drawn from the theme
/// tokens so it always matches the brand green.
class _EmptySearchArt extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 96.w,
      height: 96.w,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.primaryContainer.withValues(alpha: 0.14),
      ),
      child: Center(
        child: Container(
          width: 68.w,
          height: 68.w,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.primaryContainer.withValues(alpha: 0.24),
          ),
          child: Center(
            child: Container(
              width: 46.w,
              height: 46.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.primary,
              ),
              child: Icon(
                Icons.search_rounded,
                color: AppColors.onPrimary,
                size: 24.sp,
              ),
            ),
          ),
        ),
      ),
    );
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
                  icon: Icon(
                    Icons.close_rounded,
                    size: 18.sp,
                    color: AppColors.outline,
                  ),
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
    return Material(
      color: AppColors.surfaceContainerLowest,
      borderRadius: BorderRadius.circular(16.r),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16.r),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
          child: Row(
            children: [
              Container(
                width: 36.w,
                height: 36.w,
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainer,
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Icon(
                  Icons.history_rounded,
                  color: AppColors.primary,
                  size: 18.sp,
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Text(
                  term,
                  style: Styles.bodyMd.copyWith(
                    color: AppColors.onSurface,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              IconButton(
                onPressed: onRemove,
                tooltip: MaterialLocalizations.of(context).deleteButtonTooltip,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
                icon: Icon(
                  Icons.close_rounded,
                  color: AppColors.outline,
                  size: 18.sp,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
