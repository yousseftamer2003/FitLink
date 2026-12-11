import 'package:fitlink_user/core/di/dependency_injection.dart';
import 'package:fitlink_user/core/theme/app_colors.dart';
import 'package:fitlink_user/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:fitlink_user/features/coach_workspace/presentation/cubit/coach_workspace_cubit.dart';
import 'package:fitlink_user/features/coach_workspace/presentation/cubit/coach_workspace_state.dart';
import 'package:fitlink_user/features/coach_workspace/presentation/pages/coach_home_screen.dart';
import 'package:fitlink_user/features/coach_workspace/presentation/pages/coach_plans_screen.dart';
import 'package:fitlink_user/features/coach_workspace/presentation/pages/coach_profile_hub_screen.dart';
import 'package:fitlink_user/features/coach_workspace/presentation/pages/coach_requests_screen.dart';
import 'package:fitlink_user/features/coach_workspace/presentation/widgets/coach_bottom_nav_bar.dart';
import 'package:fitlink_user/features/notifications/presentation/cubit/notifications_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CoachMainShell extends StatefulWidget {
  const CoachMainShell({super.key});

  @override
  State<CoachMainShell> createState() => _CoachMainShellState();
}

class _CoachMainShellState extends State<CoachMainShell> {
  CoachTab _currentTab = CoachTab.home;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => getIt<AuthCubit>()),
        BlocProvider(create: (_) => getIt<NotificationsCubit>()..load(silent: true)),
        BlocProvider(create: (_) => getIt<CoachWorkspaceCubit>()..load()),
      ],
      child: BlocBuilder<CoachWorkspaceCubit, CoachWorkspaceState>(
        builder: (context, state) {
          return Scaffold(
            backgroundColor: AppColors.background,
            body: IndexedStack(
              index: _currentTab.index,
              children: const [
                CoachHomeScreen(),
                CoachPlansScreen(),
                CoachRequestsScreen(),
                CoachProfileHubScreen(),
              ],
            ),
            bottomNavigationBar: CoachBottomNavBar(
              currentTab: _currentTab,
              requestBadge: state.pendingRequestCount,
              onTabSelected: (tab) => setState(() => _currentTab = tab),
            ),
          );
        },
      ),
    );
  }
}
