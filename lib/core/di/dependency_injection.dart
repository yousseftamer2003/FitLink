import 'package:dio/dio.dart';
import 'package:fitlink_user/core/constants/app_config.dart';
import 'package:fitlink_user/core/constants/strings.dart';
import 'package:fitlink_user/core/helpers/local_storage_helper.dart';
import 'package:fitlink_user/core/networking/dio_factory.dart';
import 'package:fitlink_user/core/networking/local_token_storage.dart';
import 'package:fitlink_user/core/notifications/push_notifications.dart';
import 'package:fitlink_user/features/auth/data/repositories/auth_repo_impl.dart';
import 'package:fitlink_user/features/auth/data/services/auth_services.dart';
import 'package:fitlink_user/features/auth/data/services/google_auth_service.dart';
import 'package:fitlink_user/features/auth/domain/repositories/auth_repository.dart';
import 'package:fitlink_user/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:fitlink_user/features/coach_profile/presentation/cubit/coach_detail_cubit.dart';
import 'package:fitlink_user/features/coach_workspace/presentation/cubit/coach_workspace_cubit.dart';
import 'package:fitlink_user/features/home/presentation/cubit/coaches_cubit.dart';
import 'package:fitlink_user/features/home/presentation/cubit/home_cubit.dart';
import 'package:fitlink_user/features/home/presentation/cubit/search_cubit.dart';
import 'package:fitlink_user/features/marketplace/data/repositories/marketplace_repo_impl.dart';
import 'package:fitlink_user/features/marketplace/data/services/marketplace_services.dart';
import 'package:fitlink_user/features/marketplace/domain/repositories/marketplace_repository.dart';
import 'package:fitlink_user/features/notifications/data/repositories/notifications_repo_impl.dart';
import 'package:fitlink_user/features/notifications/data/services/notifications_services.dart';
import 'package:fitlink_user/features/notifications/domain/repositories/notifications_repository.dart';
import 'package:fitlink_user/features/notifications/presentation/cubit/notifications_cubit.dart';
import 'package:fitlink_user/features/plans/data/repositories/coach_plans_repo_impl.dart';
import 'package:fitlink_user/features/plans/data/repositories/user_plans_repo_impl.dart';
import 'package:fitlink_user/features/plans/data/services/plans_services.dart';
import 'package:fitlink_user/features/plans/domain/repositories/plans_repository.dart';
import 'package:fitlink_user/features/plans/presentation/cubit/user_plans_cubit.dart';
import 'package:fitlink_user/features/profile/data/repositories/profile_repo_impl.dart';
import 'package:fitlink_user/features/profile/data/services/profile_services.dart';
import 'package:fitlink_user/features/profile/domain/repositories/profile_repository.dart';
import 'package:fitlink_user/features/profile/presentation/cubit/profile_cubit.dart';
import 'package:fitlink_user/features/subscriptions/data/repositories/subscriptions_repo_impl.dart';
import 'package:fitlink_user/features/subscriptions/data/services/subscriptions_services.dart';
import 'package:fitlink_user/features/subscriptions/domain/repositories/subscriptions_repository.dart';
import 'package:fitlink_user/features/chat/data/realtime/reverb_chat_client.dart';
import 'package:fitlink_user/features/chat/data/repositories/chat_repo_impl.dart';
import 'package:fitlink_user/features/chat/data/services/chat_services.dart';
import 'package:fitlink_user/features/chat/domain/repositories/chat_repository.dart';
import 'package:fitlink_user/features/chat/presentation/cubit/chat_thread_cubit.dart';
import 'package:fitlink_user/features/chat/presentation/cubit/conversations_cubit.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;

Future<void> setupGetIt() async {
  await LocalStorageHelper.init();

  final tokenStorage = LocalTokenStorage();

  getIt.registerSingleton<TokenStorage>(tokenStorage);
  getIt.registerSingleton<TokenProvider>(tokenStorage);

  getIt.registerLazySingleton<Dio>(
    () => createDio(
      baseUrl: ApiEndPoints.baseUrl,
      tokenProvider: getIt<TokenProvider>(),
    ),
  );

  getIt.registerLazySingleton<PushNotifications>(
    () => PushNotifications(dio: getIt<Dio>()),
  );

  getIt.registerLazySingleton<AuthServices>(() => AuthServices(getIt<Dio>()));
  getIt.registerLazySingleton<GoogleAuthService>(
    () => GoogleAuthService(
      serverClientId: AppConfig.googleServerClientId.isEmpty
          ? null
          : AppConfig.googleServerClientId,
    ),
  );
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepoImpl(
      authServices: getIt<AuthServices>(),
      pushNotifications: getIt<PushNotifications>(),
      googleAuthService: getIt<GoogleAuthService>(),
    ),
  );
  getIt.registerFactory<AuthCubit>(
    () => AuthCubit(authRepository: getIt<AuthRepository>()),
  );

  getIt.registerLazySingleton<MarketplaceServices>(
    () => MarketplaceServices(getIt<Dio>()),
  );
  getIt.registerLazySingleton<MarketplaceRepository>(
    () => MarketplaceRepoImpl(
      marketplaceServices: getIt<MarketplaceServices>(),
    ),
  );
  getIt.registerFactory<HomeCubit>(
    () => HomeCubit(marketplaceRepository: getIt<MarketplaceRepository>()),
  );
  getIt.registerFactory<SearchCubit>(
    () => SearchCubit(
      marketplaceRepository: getIt<MarketplaceRepository>(),
      authRepository: getIt<AuthRepository>(),
    ),
  );
  getIt.registerFactory<CoachesCubit>(
    () => CoachesCubit(marketplaceRepository: getIt<MarketplaceRepository>()),
  );

  getIt.registerLazySingleton<UserPlansServices>(
    () => UserPlansServices(getIt<Dio>()),
  );
  getIt.registerLazySingleton<CoachPlansServices>(
    () => CoachPlansServices(getIt<Dio>()),
  );
  getIt.registerLazySingleton<UserPlansRepository>(
    () => UserPlansRepoImpl(userPlansServices: getIt<UserPlansServices>()),
  );
  getIt.registerLazySingleton<CoachPlansRepository>(
    () => CoachPlansRepoImpl(coachPlansServices: getIt<CoachPlansServices>()),
  );
  getIt.registerFactory<UserPlansCubit>(
    () => UserPlansCubit(
      userPlansRepository: getIt<UserPlansRepository>(),
      subscriptionsRepository: getIt<SubscriptionsRepository>(),
    ),
  );

  getIt.registerLazySingleton<SubscriptionsServices>(
    () => SubscriptionsServices(getIt<Dio>()),
  );
  getIt.registerLazySingleton<SubscriptionsRepository>(
    () => SubscriptionsRepoImpl(
      subscriptionsServices: getIt<SubscriptionsServices>(),
    ),
  );

  getIt.registerLazySingleton<NotificationsServices>(
    () => NotificationsServices(getIt<Dio>()),
  );
  getIt.registerLazySingleton<NotificationsRepository>(
    () => NotificationsRepoImpl(
      notificationsServices: getIt<NotificationsServices>(),
    ),
  );
  getIt.registerFactory<NotificationsCubit>(
    () => NotificationsCubit(
      notificationsRepository: getIt<NotificationsRepository>(),
    ),
  );

  getIt.registerLazySingleton<ChatServices>(
    () => ChatServices(getIt<Dio>()),
  );
  getIt.registerLazySingleton<ReverbChatClient>(
    () => ReverbChatClient(tokenProvider: getIt<TokenProvider>()),
  );
  getIt.registerLazySingleton<ChatRepository>(
    () => ChatRepoImpl(
      chatServices: getIt<ChatServices>(),
      reverbChatClient: getIt<ReverbChatClient>(),
    ),
  );
  getIt.registerFactory<ConversationsCubit>(
    () => ConversationsCubit(
      chatRepository: getIt<ChatRepository>(),
      authRepository: getIt<AuthRepository>(),
    ),
  );
  getIt.registerFactory<ChatThreadCubit>(
    () => ChatThreadCubit(
      chatRepository: getIt<ChatRepository>(),
      authRepository: getIt<AuthRepository>(),
    ),
  );

  getIt.registerFactory<CoachDetailCubit>(
    () => CoachDetailCubit(
      marketplaceRepository: getIt<MarketplaceRepository>(),
      subscriptionsRepository: getIt<SubscriptionsRepository>(),
    ),
  );

  getIt.registerLazySingleton<ProfileServices>(
    () => ProfileServices(getIt<Dio>()),
  );
  getIt.registerLazySingleton<ProfileRepository>(
    () => ProfileRepoImpl(profileServices: getIt<ProfileServices>()),
  );
  getIt.registerFactory<ProfileCubit>(
    () => ProfileCubit(profileRepository: getIt<ProfileRepository>()),
  );
  getIt.registerFactory<CoachWorkspaceCubit>(
    () => CoachWorkspaceCubit(
      coachPlansRepository: getIt<CoachPlansRepository>(),
      profileRepository: getIt<ProfileRepository>(),
      subscriptionsRepository: getIt<SubscriptionsRepository>(),
    ),
  );
}
