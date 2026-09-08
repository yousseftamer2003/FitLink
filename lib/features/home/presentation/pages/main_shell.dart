import 'package:fitlink_user/core/theme/app_colors.dart';
import 'package:fitlink_user/core/theme/styles.dart';
import 'package:fitlink_user/features/home/domain/mock_home_data.dart';
import 'package:fitlink_user/features/home/presentation/cubit/search_cubit.dart';
import 'package:fitlink_user/features/home/presentation/pages/home_screen.dart';
import 'package:fitlink_user/features/home/presentation/pages/search_screen.dart';
import 'package:fitlink_user/features/home/presentation/widgets/home_bottom_nav_bar.dart';
import 'package:fitlink_user/features/home/presentation/widgets/top_rated_coach_tile.dart';
import 'package:fitlink_user/features/notifications/presentation/cubit/notifications_cubit.dart';
import 'package:fitlink_user/features/profile/presentation/pages/profile_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  HomeTab _currentTab = HomeTab.home;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => SearchCubit()),
        BlocProvider(create: (_) => NotificationsCubit()),
      ],
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: IndexedStack(
          index: _currentTab.index,
          children: const [
            HomeScreen(),
            SearchScreen(showBackButton: false),
            _CoachesTab(),
            ProfileScreen(),
          ],
        ),
        bottomNavigationBar: HomeBottomNavBar(
          currentTab: _currentTab,
          onTabSelected: (tab) {
            if (tab == HomeTab.search && _currentTab != HomeTab.search) {
              setState(() => _currentTab = tab);
              return;
            }
            setState(() => _currentTab = tab);
          },
        ),
      ),
    );
  }
}

class _CoachesTab extends StatelessWidget {
  const _CoachesTab();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: EdgeInsets.all(16.w),
        children: [
          Text('All Coaches', style: Styles.sectionTitle),
          SizedBox(height: 8.h),
          Text(
            'Browse every verified coach on FitLink.',
            style: Styles.bodyMd,
          ),
          SizedBox(height: 20.h),
          ...MockHomeData.coaches.map(
            (coach) => Padding(
              padding: EdgeInsets.only(bottom: 12.h),
              child: TopRatedCoachTile(coach: coach),
            ),
          ),
        ],
      ),
    );
  }
}

