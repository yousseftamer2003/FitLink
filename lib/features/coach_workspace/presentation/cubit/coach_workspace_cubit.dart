import 'package:fitlink_user/core/apis/api_result.dart';
import 'package:fitlink_user/features/coach_workspace/domain/models/coach_workspace_models.dart';
import 'package:fitlink_user/features/plans/domain/repositories/plans_repository.dart';
import 'package:fitlink_user/features/profile/domain/repositories/profile_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'coach_workspace_state.dart';

class CoachWorkspaceCubit extends Cubit<CoachWorkspaceState> {
  CoachWorkspaceCubit({
    required CoachPlansRepository coachPlansRepository,
    required ProfileRepository profileRepository,
  })  : _plansRepository = coachPlansRepository,
        _profileRepository = profileRepository,
        super(
          CoachWorkspaceState(
            profile: _emptyProfile,
          ),
        );

  final CoachPlansRepository _plansRepository;
  final ProfileRepository _profileRepository;

  static const _emptyProfile = CoachWorkspaceProfile(
    id: '',
    name: '',
    phone: '',
    email: '',
    bio: '',
    yearsOfExperience: 0,
    hourlyPrice: 0,
    monthlyPrice: 0,
    availableOnline: false,
    availableInPerson: false,
    availabilityDays: '',
    specializations: [],
    skills: [],
    certificates: [],
    transformations: [],
  );

  void setPlanFilter(CoachPlanFilter filter) {
    if (state.planFilter == filter) return;
    emit(state.copyWith(planFilter: filter));
  }

  void setRequestFilter(CoachRequestFilter filter) {
    if (state.requestFilter == filter) return;
    emit(state.copyWith(requestFilter: filter));
  }

  void setClientQuery(String query) {
    emit(state.copyWith(clientQuery: query));
  }

  Future<void> load({bool refresh = false}) async {
    emit(
      state.copyWith(
        isRefreshing: refresh,
        isLoading: !refresh,
        errorMessage: null,
      ),
    );
    final profileResult = await _profileRepository.getCoachProfile();
    final plansResult = await _plansRepository.listPlans();
    final requestsResult = await _plansRepository.listRequests();

    var profile = state.profile;
    var error = state.errorMessage;
    profileResult.when(
      success: (data) => profile = data,
      failure: (e) => error = e.message,
    );

    var plans = state.plans;
    plansResult.when(
      success: (data) => plans = data.plans,
      failure: (e) => error = e.message,
    );

    var requests = state.requests;
    requestsResult.when(
      success: (data) => requests = data,
      failure: (e) => error = e.message,
    );

    final clients = requests
        .where((r) => r.status == CoachAssignmentStatus.active)
        .map(
          (r) => CoachClient(
            id: r.clientId,
            name: r.clientName,
            planTitle: r.planTitle,
            goal: r.clientGoal,
            currentDay: 1,
            durationDays: state.planById(r.planId)?.durationDays ?? 28,
            status: r.status,
            startedAtLabel: r.requestedAtLabel,
          ),
        )
        .toList();

    emit(
      state.copyWith(
        profile: profile,
        plans: plans,
        requests: requests,
        clients: clients,
        isRefreshing: false,
        isLoading: false,
        errorMessage: error,
      ),
    );
  }

  Future<void> refresh() => load(refresh: true);

  Future<void> acceptRequest(String requestId, {String? startedAt}) async {
    final result = await _plansRepository.acceptRequest(
      assignmentId: requestId,
      startedAt: startedAt,
    );
    result.when(
      success: (_) => load(refresh: true),
      failure: (error) => emit(state.copyWith(errorMessage: error.message)),
    );
  }

  Future<void> rejectRequest(String requestId) async {
    final result = await _plansRepository.rejectRequest(requestId);
    result.when(
      success: (_) => load(refresh: true),
      failure: (error) => emit(state.copyWith(errorMessage: error.message)),
    );
  }

  Future<void> upsertPlan(CoachPlan plan) async {
    final isNew = !state.plans.any((item) => item.id == plan.id);
    final result = isNew
        ? await _plansRepository.createPlan(
            title: plan.title,
            price: plan.price,
            description: plan.description,
            goal: plan.goal,
            durationDays: plan.durationDays,
            experienceLevel: plan.experienceLevel,
            status: plan.status,
            notes: plan.notes,
          )
        : await _plansRepository.updatePlan(plan);
    result.when(
      success: (_) => load(refresh: true),
      failure: (error) => emit(state.copyWith(errorMessage: error.message)),
    );
  }

  Future<void> deletePlan(String planId) async {
    final result = await _plansRepository.deletePlan(planId);
    result.when(
      success: (_) => load(refresh: true),
      failure: (error) => emit(state.copyWith(errorMessage: error.message)),
    );
  }

  Future<void> addMeal(String planId, CoachPlanMeal meal) async {
    final result = await _plansRepository.addMeal(planId, meal);
    result.when(
      success: (_) => load(refresh: true),
      failure: (error) => emit(state.copyWith(errorMessage: error.message)),
    );
  }

  Future<void> addExercise(String planId, CoachPlanExercise exercise) async {
    final result = await _plansRepository.addExercise(planId, exercise);
    result.when(
      success: (_) => load(refresh: true),
      failure: (error) => emit(state.copyWith(errorMessage: error.message)),
    );
  }

  Future<void> updateProfile(CoachWorkspaceProfile profile) async {
    final result = await _profileRepository.updateCoachProfile(
      UpdateCoachProfileInput(
        fullName: profile.name,
        phone: profile.phone,
        email: profile.email,
        bio: profile.bio,
        yearsOfExperience: profile.yearsOfExperience,
        hourlyPrice: profile.hourlyPrice,
        monthlyPrice: profile.monthlyPrice,
        availableOnline: profile.availableOnline,
        availableInPerson: profile.availableInPerson,
        availabilityDays: profile.availabilityDays,
        skills: profile.skills,
      ),
    );
    result.when(
      success: (updated) => emit(state.copyWith(profile: updated)),
      failure: (error) => emit(state.copyWith(errorMessage: error.message)),
    );
  }

  Future<void> deleteAccount(String password) async {
    final result = await _profileRepository.deleteCoachAccount(password);
    result.when(
      success: (_) => emit(state.copyWith(accountDeleted: true)),
      failure: (error) => emit(state.copyWith(errorMessage: error.message)),
    );
  }
}
