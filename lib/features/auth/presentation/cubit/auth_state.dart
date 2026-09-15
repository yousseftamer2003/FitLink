part of 'auth_cubit.dart';

@freezed
class AuthState with _$AuthState {
  const factory AuthState.initial() = _Initial;

  const factory AuthState.loginLoading() = _LoginLoading;
  const factory AuthState.loginSuccess(UserEntity user) = _LoginSuccess;
  const factory AuthState.loginFailure(String message) = _LoginFailure;

  const factory AuthState.registerLoading() = _RegisterLoading;
  const factory AuthState.registerSuccess(UserEntity user) = _RegisterSuccess;
  const factory AuthState.registerFailure(String message) = _RegisterFailure;

  const factory AuthState.registerCoachLoading() = _RegisterCoachLoading;
  const factory AuthState.registerCoachSuccess(UserEntity user) =
      _RegisterCoachSuccess;
  const factory AuthState.registerCoachFailure(String message) =
      _RegisterCoachFailure;

  const factory AuthState.specializationsLoading() = _SpecializationsLoading;
  const factory AuthState.specializationsSuccess(
    List<SpecializationEntity> specializations,
  ) = _SpecializationsSuccess;
  const factory AuthState.specializationsFailure(String message) =
      _SpecializationsFailure;

  const factory AuthState.getUserLoading() = _GetUserLoading;
  const factory AuthState.getUserSuccess(UserEntity user) = _GetUserSuccess;
  const factory AuthState.getUserFailure(String message) = _GetUserFailure;

  const factory AuthState.logoutLoading() = _LogoutLoading;
  const factory AuthState.logoutSuccess() = _LogoutSuccess;
  const factory AuthState.logoutFailure(String message) = _LogoutFailure;
}
