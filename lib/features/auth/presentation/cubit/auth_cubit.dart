import 'package:bloc/bloc.dart';
import 'package:fitlink_user/core/apis/api_result.dart';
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
}
