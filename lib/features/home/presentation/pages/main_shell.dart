import 'package:fitlink_user/core/di/dependency_injection.dart';
import 'package:fitlink_user/core/theme/app_colors.dart';
import 'package:fitlink_user/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:fitlink_user/features/home/presentation/cubit/coaches_cubit.dart';
import 'package:fitlink_user/features/home/presentation/cubit/home_cubit.dart';
import 'package:fitlink_user/features/home/presentation/cubit/search_cubit.dart';
import 'package:fitlink_user/features/home/presentation/pages/coaches_screen.dart';
import 'package:fitlink_user/features/home/presentation/pages/home_screen.dart';
import 'package:fitlink_user/features/home/presentation/pages/search_screen.dart';
import 'package:fitlink_user/features/home/presentation/widgets/home_bottom_nav_bar.dart';
import 'package:fitlink_user/features/notifications/presentation/cubit/notifications_cubit.dart';
import 'package:fitlink_user/features/profile/presentation/cubit/profile_cubit.dart';
import 'package:fitlink_user/features/profile/presentation/pages/profile_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key, this.initialTab = HomeTab.home});

  final HomeTab initialTab;

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  late HomeTab _currentTab = widget.initialTab;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => getIt<AuthCubit>()..loadSpecializations()),
        BlocProvider(create: (_) => getIt<HomeCubit>()..load()),
        BlocProvider(
          create: (_) => getIt<SearchCubit>()..loadSpecializations(),
        ),
        BlocProvider(create: (_) => getIt<NotificationsCubit>()..load(silent: true)),
        BlocProvider(create: (_) => getIt<CoachesCubit>()..load()),
        BlocProvider(create: (_) => getIt<ProfileCubit>()..load()),
      ],
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: IndexedStack(
          index: _currentTab.index,
          children: [
            const HomeScreen(),
            SearchScreen(
              showBackButton: false,
              onBrowseCoaches: () =>
                  setState(() => _currentTab = HomeTab.coaches),
            ),
            const CoachesScreen(),
            const ProfileScreen(),
          ],
        ),
        bottomNavigationBar: HomeBottomNavBar(
          currentTab: _currentTab,
          onTabSelected: (tab) {
            setState(() => _currentTab = tab);
          },
        ),
      ),
    );
  }
}
