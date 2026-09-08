part of 'auth_cubit.dart';

@freezed
class AuthState with _$AuthState {
  const factory AuthState.initial() = _Initial;

  const factory AuthState.registerLoading() = _RegisterLoading;
  const factory AuthState.registerSuccess(UserEntity user) = _RegisterSuccess;
  const factory AuthState.registerFailure(String message) = _RegisterFailure;
}
