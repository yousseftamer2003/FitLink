import 'package:fitlink_user/core/helpers/extensions.dart';
import 'package:fitlink_user/core/router/routes.dart';
import 'package:fitlink_user/core/theme/app_colors.dart';
import 'package:fitlink_user/core/theme/styles.dart';
import 'package:fitlink_user/features/home/domain/mock_home_data.dart';
import 'package:fitlink_user/features/home/presentation/constants/home_assets.dart';
import 'package:fitlink_user/features/home/presentation/widgets/category_grid.dart';
import 'package:fitlink_user/features/home/presentation/widgets/compact_offer_banner.dart';
import 'package:fitlink_user/features/home/presentation/widgets/create_post_cta_card.dart';
import 'package:fitlink_user/features/home/presentation/widgets/featured_coach_card.dart';
import 'package:fitlink_user/features/home/presentation/widgets/home_search_bar.dart';
import 'package:fitlink_user/features/home/presentation/widgets/home_shared_widgets.dart';
import 'package:fitlink_user/features/home/presentation/widgets/promo_banner_card.dart';
import 'package:fitlink_user/features/home/presentation/widgets/top_rated_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fitlink_user/features/home/domain/models/fitness_category.dart';
import 'package:fitlink_user/features/home/presentation/cubit/search_cubit.dart';
import 'package:fitlink_user/features/notifications/presentation/cubit/notifications_cubit.dart';
import 'package:fitlink_user/features/notifications/presentation/cubit/notifications_state.dart';
import 'package:flutter_svg/svg.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final featured = MockHomeData.featuredCoaches;
    final topRated = MockHomeData.topRatedCoaches;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: _HomeHeader(userName: MockHomeData.userName),
            ),
            SliverPadding(
              padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 24.h),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  HomeSearchBar(onTap: () => _openSearch(context)),
                  SizedBox(height: 16.h),
                  const CompactOfferBanner(),
                  SizedBox(height: 24.h),
                  const PromoBannerCard(),
                  SizedBox(height: 24.h),
                  const MarketplaceStatsStrip(),
                  SizedBox(height: 24.h),
                  const CreatePostCtaCard(),
                  SizedBox(height: 32.h),
                  SectionHeader(
                    title: 'Browse by Specialty',
                    actionLabel: 'See All',
                    onAction: () => _openSearch(context),
                  ),
                  SizedBox(height: 16.h),
                  CategoryGrid(
                    categories: MockHomeData.categories,
                    onCategoryTap: (category) =>
                        _onCategoryTap(context, category),
                  ),
                  SizedBox(height: 32.h),
                  SectionHeader(
                    title: 'Featured Coaches',
                    actionLabel: 'See All',
                    onAction: () => _openSearchResults(context),
                  ),
                  SizedBox(height: 16.h),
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
                          onTap: () => context.openCoachProfile(coach.id),
                          onBook: () => context.openCoachProfile(coach.id),
                        );
                      },
                    ),
                  ),
                  SizedBox(height: 32.h),
                  SectionHeader(
                    title: 'Top Rated This Week',
                    actionLabel: 'See All',
                    onAction: () => _openSearchResults(context),
                  ),
                  SizedBox(height: 8.h),
                  TopRatedSection(
                    coaches: topRated,
                    onCoachTap: (coach) => context.openCoachProfile(coach.id),
                    onViewAll: () => _openSearchResults(context),
                  ),
                  SizedBox(height: 16.h),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _onCategoryTap(BuildContext context, FitnessCategory category) {
    final cubit = context.read<SearchCubit>();
    cubit.searchByCategory(category.name);
    Navigator.of(context).pushNamed(Routes.searchResults);
  }

  void _openSearch(BuildContext context) {
    Navigator.of(context).pushNamed(Routes.search);
  }

  void _openSearchResults(BuildContext context) {
    Navigator.of(context).pushNamed(Routes.searchResults);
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
              border: Border.all(color: AppColors.primary, width: 2),
              color: AppColors.surfaceContainerHigh,
            ),
            child: Icon(
              Icons.person_rounded,
              color: AppColors.onSurfaceVariant,
              size: 22.sp,
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Good morning,', style: Styles.homeGreeting),
                Text(userName, style: Styles.homeUserName),
              ],
            ),
          ),
          BlocBuilder<NotificationsCubit, NotificationsState>(
            builder: (context, state) {
              final unread = state.unreadCount;
              return Semantics(
                button: true,
                label: unread > 0
                    ? 'Notifications, $unread unread'
                    : 'Notifications',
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
                          ),
                          if (unread > 0)
                            Positioned(
                              top: 10.h,
                              right: 10.w,
                              child: Container(
                                width: 8.w,
                                height: 8.w,
                                decoration: const BoxDecoration(
                                  color: AppColors.tertiaryContainer,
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
