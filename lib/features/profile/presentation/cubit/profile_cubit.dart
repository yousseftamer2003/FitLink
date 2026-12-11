import 'package:bloc/bloc.dart';
import 'package:fitlink_user/core/apis/api_result.dart';
import 'package:fitlink_user/features/auth/domain/entities/user_entity.dart';
import 'package:fitlink_user/features/profile/domain/repositories/profile_repository.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:fitlink_user/core/localization/labels.dart';

part 'profile_state.dart';
part 'profile_cubit.freezed.dart';

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit({required ProfileRepository profileRepository})
      : _repository = profileRepository,
        super(const ProfileState.initial());

  final ProfileRepository _repository;

  Future<void> load() async {
    emit(const ProfileState.loading());
    final result = await _repository.getUserProfile();
    result.when(
      success: (user) => emit(ProfileState.success(user)),
      failure: (error) => emit(ProfileState.failure(error.message)),
    );
  }

  Future<void> update(UpdateUserProfileInput input) async {
    emit(const ProfileState.saving());
    final result = await _repository.updateUserProfile(input);
    result.when(
      success: (user) => emit(
        ProfileState.success(user, messageCode: AppMessage.profileSaved),
      ),
      failure: (error) => emit(ProfileState.failure(error.message)),
    );
  }

  Future<void> deleteAccount(String password) async {
    emit(const ProfileState.deleting());
    final result = await _repository.deleteUserAccount(password);
    result.when(
      success: (_) => emit(const ProfileState.deleted()),
      failure: (error) => emit(ProfileState.failure(error.message)),
    );
  }
}
