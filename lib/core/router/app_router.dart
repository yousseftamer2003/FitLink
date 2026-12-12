import 'package:fitlink_user/core/di/dependency_injection.dart';
import 'package:fitlink_user/core/router/routes.dart';
import 'package:fitlink_user/features/auth/domain/entities/specialization_entity.dart';
import 'package:fitlink_user/features/auth/domain/entities/user_entity.dart';
import 'package:fitlink_user/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:fitlink_user/features/auth/presentation/ui/pages/coach_register_screen.dart';
import 'package:fitlink_user/features/auth/presentation/ui/pages/forgot_password_screen.dart';
import 'package:fitlink_user/features/auth/presentation/ui/pages/login_screen.dart';
import 'package:fitlink_user/features/auth/presentation/ui/pages/otp_verification_screen.dart';
import 'package:fitlink_user/features/auth/presentation/ui/pages/register_screen.dart';
import 'package:fitlink_user/features/auth/presentation/ui/pages/reset_password_screen.dart';
import 'package:fitlink_user/features/chat/presentation/chat_thread_args.dart';
import 'package:fitlink_user/features/chat/presentation/cubit/chat_thread_cubit.dart';
import 'package:fitlink_user/features/chat/presentation/cubit/conversations_cubit.dart';
import 'package:fitlink_user/features/chat/presentation/ui/pages/chat_thread_screen.dart';
import 'package:fitlink_user/features/chat/presentation/ui/pages/conversations_screen.dart';
import 'package:fitlink_user/features/coach_profile/presentation/cubit/coach_detail_cubit.dart';
import 'package:fitlink_user/features/coach_profile/presentation/pages/coach_profile_screen.dart';
import 'package:fitlink_user/features/coach_workspace/presentation/cubit/coach_workspace_cubit.dart';
import 'package:fitlink_user/features/coach_workspace/presentation/pages/coach_clients_screen.dart';
import 'package:fitlink_user/features/coach_workspace/presentation/pages/coach_edit_profile_screen.dart';
import 'package:fitlink_user/features/coach_workspace/presentation/pages/coach_main_shell.dart';
import 'package:fitlink_user/features/coach_workspace/presentation/pages/coach_plan_detail_screen.dart';
import 'package:fitlink_user/features/coach_workspace/presentation/pages/coach_plan_editor_screen.dart';
import 'package:fitlink_user/features/coach_workspace/presentation/pages/coach_plans_screen.dart';
import 'package:fitlink_user/features/coach_workspace/presentation/pages/coach_request_detail_screen.dart';
import 'package:fitlink_user/features/coach_workspace/presentation/pages/coach_subscription_detail_screen.dart';
import 'package:fitlink_user/features/coach_workspace/presentation/pages/coach_requests_screen.dart';
import 'package:fitlink_user/features/plans/presentation/cubit/user_plans_cubit.dart';
import 'package:fitlink_user/features/plans/presentation/pages/user_plans_screen.dart';
import 'package:fitlink_user/features/profile/presentation/cubit/profile_cubit.dart';
import 'package:fitlink_user/features/profile/presentation/pages/complete_profile_screen.dart';
import 'package:fitlink_user/features/profile/presentation/pages/edit_profile_screen.dart';
import 'package:fitlink_user/features/home/presentation/cubit/search_cubit.dart';
import 'package:fitlink_user/features/notifications/presentation/cubit/notifications_cubit.dart';
import 'package:fitlink_user/features/notifications/presentation/pages/notifications_screen.dart';
import 'package:fitlink_user/features/home/presentation/pages/main_shell.dart';
import 'package:fitlink_user/features/home/presentation/widgets/home_bottom_nav_bar.dart';
import 'package:fitlink_user/features/home/presentation/pages/search_results_screen.dart';
import 'package:fitlink_user/features/home/presentation/pages/search_screen.dart';
import 'package:fitlink_user/features/onboarding/presentation/cubit/onboarding_cubit.dart';
import 'package:fitlink_user/features/onboarding/presentation/pages/onboarding_screen.dart';
import 'package:fitlink_user/features/onboarding/presentation/pages/role_selection_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AppRouter {
  Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.onboarding:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => OnboardingCubit(),
            child: const OnboardingScreen(),
          ),
        );
      case Routes.roleSelection:
        return MaterialPageRoute(builder: (_) => const RoleSelectionScreen());
      case Routes.login:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => getIt<AuthCubit>(),
            child: const LoginScreen(),
          ),
        );
      case Routes.register:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => getIt<AuthCubit>(),
            child: const RegisterScreen(),
          ),
        );
      case Routes.registerCoach:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => getIt<AuthCubit>(),
            child: const CoachRegisterScreen(),
          ),
        );
      case Routes.forgotPassword:
        return MaterialPageRoute(builder: (_) => const ForgotPasswordScreen());
      case Routes.verifyCode:
        return MaterialPageRoute(builder: (_) => const OtpVerificationScreen());
      case Routes.resetPassword:
        return MaterialPageRoute(builder: (_) => const ResetPasswordScreen());
      case Routes.home:
        final tab = settings.arguments;
        return MaterialPageRoute(
          builder: (_) => MainShell(
            initialTab: tab is HomeTab ? tab : HomeTab.home,
          ),
        );
      case Routes.coachHome:
        return MaterialPageRoute(builder: (_) => const CoachMainShell());
      case Routes.coachPlans:
        return MaterialPageRoute(
          builder: (context) => _withCoachWorkspace(
            context,
            const CoachPlansScreen(showBackButton: true),
          ),
        );
      case Routes.coachPlanDetail:
        final planId = settings.arguments as String? ?? '';
        return MaterialPageRoute(
          builder: (context) => _withCoachWorkspace(
            context,
            CoachPlanDetailScreen(planId: planId),
          ),
        );
      case Routes.coachPlanEditor:
        final planId = settings.arguments as String?;
        return MaterialPageRoute(
          builder: (context) => _withCoachWorkspace(
            context,
            CoachPlanEditorScreen(planId: planId),
          ),
        );
      case Routes.coachRequests:
        return MaterialPageRoute(
          builder: (context) => _withCoachWorkspace(
            context,
            const CoachRequestsScreen(showBackButton: true),
          ),
        );
      case Routes.coachRequestDetail:
        final requestId = settings.arguments as String? ?? '';
        return MaterialPageRoute(
          builder: (context) => _withCoachWorkspace(
            context,
            CoachRequestDetailScreen(requestId: requestId),
          ),
        );
      case Routes.coachSubscriptionDetail:
        final subscriptionId = settings.arguments as String? ?? '';
        return MaterialPageRoute(
          builder: (context) => _withCoachWorkspace(
            context,
            CoachSubscriptionDetailScreen(subscriptionId: subscriptionId),
          ),
        );
      case Routes.coachClients:
        return MaterialPageRoute(
          builder: (context) => _withCoachWorkspace(
            context,
            const CoachClientsScreen(),
          ),
        );
      case Routes.coachEditProfile:
        return MaterialPageRoute(
          builder: (context) => _withCoachWorkspace(
            context,
            const CoachEditProfileScreen(),
          ),
        );
      case Routes.search:
        return MaterialPageRoute(
          builder: (context) {
            SearchCubit? existingCubit;
            try {
              existingCubit = context.read<SearchCubit>();
            } catch (_) {}

            if (existingCubit != null) {
              return BlocProvider.value(
                value: existingCubit,
                child: const SearchScreen(),
              );
            }

            return BlocProvider(
              create: (_) => getIt<SearchCubit>(),
              child: const SearchScreen(),
            );
          },
        );
      case Routes.searchResults:
        return MaterialPageRoute(
          builder: (context) {
            SearchCubit? existingCubit;
            try {
              existingCubit = context.read<SearchCubit>();
            } catch (_) {}

            final args = settings.arguments;
            List<SpecializationEntity>? selected;
            if (args is List<SpecializationEntity>) {
              selected = args;
            } else if (args is List) {
              selected = args.whereType<SpecializationEntity>().toList();
            }

            if (existingCubit != null) {
              return BlocProvider.value(
                value: existingCubit,
                child: const SearchResultsScreen(),
              );
            }

            return BlocProvider(
              create: (_) {
                final cubit = getIt<SearchCubit>()..loadSpecializations();
                if (selected != null && selected.isNotEmpty) {
                  cubit.searchBySpecializations(selected);
                } else {
                  cubit.submitSearch();
                }
                return cubit;
              },
              child: const SearchResultsScreen(),
            );
          },
        );
      case Routes.coachProfile:
        final coachId = settings.arguments as String? ?? '';
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => getIt<CoachDetailCubit>()..load(coachId),
            child: CoachProfileScreen(coachId: coachId),
          ),
        );
      case Routes.userPlans:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => getIt<UserPlansCubit>()..load(),
            child: const UserPlansScreen(),
          ),
        );
      case Routes.userPlanDetail:
        final planId = settings.arguments as String? ?? '';
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => getIt<UserPlansCubit>()..loadDetail(planId),
            child: UserPlanDetailScreen(planId: planId),
          ),
        );
      case Routes.conversations:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => getIt<ConversationsCubit>()..load(),
            child: const ConversationsScreen(),
          ),
        );
      case Routes.chatThread:
        final threadArgs = settings.arguments is ChatThreadArgs
            ? settings.arguments as ChatThreadArgs
            : ChatThreadArgs(
                conversationId: settings.arguments is String
                    ? settings.arguments as String
                    : null,
              );
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => getIt<ChatThreadCubit>()..open(threadArgs),
            child: ChatThreadScreen(args: threadArgs),
          ),
        );
      case Routes.editProfile:
        return MaterialPageRoute(
          builder: (context) {
            ProfileCubit? existing;
            try {
              existing = context.read<ProfileCubit>();
            } catch (_) {}
            if (existing != null) {
              return BlocProvider.value(
                value: existing,
                child: const EditProfileScreen(),
              );
            }
            return BlocProvider(
              create: (_) => getIt<ProfileCubit>()..load(),
              child: const EditProfileScreen(),
            );
          },
        );
      case Routes.completeProfile:
        final incompleteUser = settings.arguments is UserEntity
            ? settings.arguments as UserEntity
            : null;
        return MaterialPageRoute(
          builder: (_) => MultiBlocProvider(
            providers: [
              BlocProvider(create: (_) => getIt<ProfileCubit>()),
              BlocProvider(create: (_) => getIt<AuthCubit>()),
            ],
            child: CompleteProfileScreen(user: incompleteUser),
          ),
        );
      case Routes.notifications:
        return MaterialPageRoute(
          builder: (context) {
            NotificationsCubit? existingCubit;
            try {
              existingCubit = context.read<NotificationsCubit>();
            } catch (_) {}

            if (existingCubit != null) {
              return BlocProvider.value(
                value: existingCubit,
                child: const NotificationsScreen(),
              );
            }

            return BlocProvider(
              create: (_) => getIt<NotificationsCubit>(),
              child: const NotificationsScreen(),
            );
          },
        );
      default:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(child: Text('404')),
          ),
        );
    }
  }

  Widget _withCoachWorkspace(BuildContext context, Widget child) {
    CoachWorkspaceCubit? existingCubit;
    try {
      existingCubit = context.read<CoachWorkspaceCubit>();
    } catch (_) {}

    if (existingCubit != null) {
      return BlocProvider.value(value: existingCubit, child: child);
    }

    return BlocProvider(
      create: (_) => getIt<CoachWorkspaceCubit>()..load(),
      child: child,
    );
  }
}

