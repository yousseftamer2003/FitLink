part of 'home_cubit.dart';

@freezed
class HomeState with _$HomeState {
  const factory HomeState.initial() = _HomeInitial;
  const factory HomeState.loading() = _HomeLoading;
  const factory HomeState.success({
    required String userName,
    String? photoUrl,
    String? goal,
    required int activeCoachesCount,
    required int activePlansCount,
    required List<CoachModel> coaches,
    HomeTodayModel? today,
  }) = _HomeSuccess;
  const factory HomeState.failure(String message) = _HomeFailure;
}
