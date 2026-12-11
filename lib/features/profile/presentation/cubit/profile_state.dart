part of 'profile_cubit.dart';

@freezed
class ProfileState with _$ProfileState {
  const factory ProfileState.initial() = _ProfileInitial;
  const factory ProfileState.loading() = _ProfileLoading;
  const factory ProfileState.saving() = _ProfileSaving;
  const factory ProfileState.deleting() = _ProfileDeleting;
  const factory ProfileState.success(
    UserEntity user, {
    String? message,
    AppMessage? messageCode,
  }) = _ProfileSuccess;
  const factory ProfileState.deleted() = _ProfileDeleted;
  const factory ProfileState.failure(String message) = _ProfileFailure;
}
