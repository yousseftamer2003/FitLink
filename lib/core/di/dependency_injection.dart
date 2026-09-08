import 'package:dio/dio.dart';
import 'package:fitlink_user/core/constants/strings.dart';
import 'package:fitlink_user/core/helpers/local_storage_helper.dart';
import 'package:fitlink_user/core/networking/dio_factory.dart';
import 'package:fitlink_user/core/networking/local_token_storage.dart';
import 'package:fitlink_user/features/auth/data/repositories/auth_repo_impl.dart';
import 'package:fitlink_user/features/auth/data/services/auth_services.dart';
import 'package:fitlink_user/features/auth/domain/repositories/auth_repository.dart';
import 'package:fitlink_user/features/auth/presentation/cubit/auth_cubit.dart';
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


  getIt.registerLazySingleton<AuthServices>(() => AuthServices(getIt<Dio>()));
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepoImpl(authServices: getIt<AuthServices>()),
  );

  getIt.registerFactory<AuthCubit>(() => AuthCubit(authRepository: getIt<AuthRepository>()));
}