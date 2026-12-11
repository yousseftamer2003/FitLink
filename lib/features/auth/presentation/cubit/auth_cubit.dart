import 'package:bloc/bloc.dart';
import 'package:fitlink_user/core/apis/api_result.dart';
import 'package:fitlink_user/features/auth/data/services/google_auth_service.dart';
import 'package:fitlink_user/features/auth/domain/entities/specialization_entity.dart';
import 'package:fitlink_user/features/auth/domain/entities/user_entity.dart';
import 'package:fitlink_user/features/auth/domain/repositories/auth_repository.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_state.dart';
part 'auth_cubit.freezed.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit({required AuthRepository authRepository})
    : _authRepository = authRepository,
      super(AuthState.initial());

  final AuthRepository _authRepository;
  List<SpecializationEntity> specializations = const [];

  Future<void> loadSpecializations() async {
    emit(AuthState.specializationsLoading());

    final result = await _authRepository.getSpecializations();

    result.when(
      success: (data) {
        specializations = data;
        emit(AuthState.specializationsSuccess(data));
      },
      failure: (error) => emit(AuthState.specializationsFailure(error.message)),
    );
  }

  Future<void> login({
    required String phone,
    required String password,
  }) async {
    emit(AuthState.loginLoading());

    final result = await _authRepository.login(
      phone: phone,
      password: password,
    );

    result.when(
      success: (data) => emit(AuthState.loginSuccess(data)),
      failure: (error) => emit(AuthState.loginFailure(error.message)),
    );
  }

  /// Signs in with Google. A canceled sheet returns the screen to its normal
  /// state instead of showing an error.
  Future<void> signInWithGoogle() async {
    emit(AuthState.loginLoading());

    final result = await _authRepository.signInWithGoogle();

    result.when(
      success: (data) => emit(AuthState.loginSuccess(data)),
      failure: (error) => emit(
        error.message == GoogleSignInFailure.canceledMessage
            ? AuthState.initial()
            : AuthState.loginFailure(error.message),
      ),
    );
  }

  Future<void> register({
    required String name,
    required String email,
    required String password,
    required String confirmPassword,
    required String phone,
    required String gender,
    required String birthDate,
    required double height,
    required double weight,
    required String goal,
    required String experienceLevel,
  }) async {
    emit(AuthState.registerLoading());

    final result = await _authRepository.register(
      name: name,
      email: email,
      password: password,
      confirmPassword: confirmPassword,
      phone: phone,
      gender: gender,
      birthDate: birthDate,
      height: height,
      weight: weight,
      goal: goal,
      experienceLevel: experienceLevel,
    );

    result.when(
      success: (data) => emit(AuthState.registerSuccess(data)),
      failure: (error) => emit(AuthState.registerFailure(error.message)),
    );
  }

  Future<void> registerCoach({
    required String name,
    required String phone,
    required String password,
    required String confirmPassword,
    String? email,
    String? gender,
    String? birthDate,
    String? bio,
    int? yearsOfExperience,
    double? hourlyPrice,
    double? monthlySubscription,
    required List<int> specializationIds,
    bool? availableOnline,
    bool? availableInPerson,
    required String certificateTitle,
    String? certificateIssuer,
    required String certificateImagePath,
  }) async {
    emit(AuthState.registerCoachLoading());

    final result = await _authRepository.registerCoach(
      name: name,
      phone: phone,
      password: password,
      confirmPassword: confirmPassword,
      email: email,
      gender: gender,
      birthDate: birthDate,
      bio: bio,
      yearsOfExperience: yearsOfExperience,
      hourlyPrice: hourlyPrice,
      monthlySubscription: monthlySubscription,
      specializationIds: specializationIds,
      availableOnline: availableOnline,
      availableInPerson: availableInPerson,
      certificateTitle: certificateTitle,
      certificateIssuer: certificateIssuer,
      certificateImagePath: certificateImagePath,
    );

    result.when(
      success: (data) => emit(AuthState.registerCoachSuccess(data)),
      failure: (error) => emit(AuthState.registerCoachFailure(error.message)),
    );
  }

  Future<void> getUser() async {
    emit(AuthState.getUserLoading());

    final result = await _authRepository.getUser();

    result.when(
      success: (data) => emit(AuthState.getUserSuccess(data)),
      failure: (error) => emit(AuthState.getUserFailure(error.message)),
    );
  }

  Future<void> logout() async {
    emit(AuthState.logoutLoading());

    final result = await _authRepository.logout();

    result.when(
      success: (_) => emit(AuthState.logoutSuccess()),
      failure: (error) => emit(AuthState.logoutFailure(error.message)),
    );
  }
}
