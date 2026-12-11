import 'package:fitlink_user/core/apis/api_result.dart';
import 'package:fitlink_user/features/coach_workspace/domain/models/coach_workspace_models.dart';
import 'package:fitlink_user/features/plans/domain/repositories/plans_repository.dart';
import 'package:fitlink_user/features/profile/domain/repositories/profile_repository.dart';
import 'package:fitlink_user/features/subscriptions/domain/entities/subscription_entity.dart';
import 'package:fitlink_user/features/subscriptions/domain/repositories/subscriptions_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'coach_workspace_state.dart';

class CoachWorkspaceCubit extends Cubit<CoachWorkspaceState> {
  CoachWorkspaceCubit({
    required CoachPlansRepository coachPlansRepository,
    required ProfileRepository profileRepository,
    required SubscriptionsRepository subscriptionsRepository,
  })  : _plansRepository = coachPlansRepository,
        _profileRepository = profileRepository,
        _subscriptionsRepository = subscriptionsRepository,
        super(
          CoachWorkspaceState(
            profile: _emptyProfile,
          ),
        );

  final CoachPlansRepository _plansRepository;
  final ProfileRepository _profileRepository;
  final SubscriptionsRepository _subscriptionsRepository;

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

  void _emitIfOpen(CoachWorkspaceState next) {
    if (isClosed) return;
    emit(next);
  }

  void setPlanFilter(CoachPlanFilter filter) {
    if (state.planFilter == filter) return;
    _emitIfOpen(state.copyWith(planFilter: filter));
  }

  void setRequestFilter(CoachRequestFilter filter) {
    if (state.requestFilter == filter) return;
    _emitIfOpen(state.copyWith(requestFilter: filter));
  }

  void setClientQuery(String query) {
    _emitIfOpen(state.copyWith(clientQuery: query));
  }

  Future<void> load({bool refresh = false}) async {
    if (isClosed) return;
    _emitIfOpen(
      state.copyWith(
        isRefreshing: refresh,
        isLoading: !refresh,
        errorMessage: null,
      ),
    );
    final profileResult = await _profileRepository.getCoachProfile();
    final plansResult = await _plansRepository.listPlans();
    final requestsResult = await _plansRepository.listRequests();
    final subscriptionsResult =
        await _subscriptionsRepository.listCoachSubscriptions();
    if (isClosed) return;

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

    var subscriptions = state.subscriptions;
    subscriptionsResult.when(
      success: (data) => subscriptions = data,
      failure: (e) => error = e.message,
    );

    final clients = _buildClients(
      requests: requests,
      subscriptions: subscriptions,
      plans: plans,
    );

    _emitIfOpen(
      state.copyWith(
        profile: profile,
        plans: plans,
        requests: requests,
        subscriptions: subscriptions,
        clients: clients,
        isRefreshing: false,
        isLoading: false,
        errorMessage: error,
      ),
    );
  }

  List<CoachClient> _buildClients({
    required List<CoachPlanRequest> requests,
    required List<SubscriptionEntity> subscriptions,
    required List<CoachPlan> plans,
  }) {
    CoachPlan? planById(String id) {
      for (final plan in plans) {
        if (plan.id == id) return plan;
      }
      return null;
    }

    final clients = <String, CoachClient>{};

    for (final request in requests) {
      if (request.status != CoachAssignmentStatus.active) continue;
      clients[request.clientId] = CoachClient(
        id: request.clientId,
        name: request.clientName,
        planTitle: request.planTitle,
        goal: request.clientGoal,
        currentDay: 1,
        durationDays: planById(request.planId)?.durationDays ?? 28,
        status: request.status,
        startedAtLabel: request.requestedAtLabel,
      );
    }

    for (final subscription in subscriptions) {
      if (subscription.status != SubscriptionStatus.active) continue;
      final title = subscription.type == SubscriptionType.monthly
          ? ''
          : (subscription.planTitle ?? '');
      final goal = subscription.clientGoal ?? '—';
      final name = subscription.clientName ?? '';
      clients[subscription.clientId] = CoachClient(
        id: subscription.clientId,
        name: name,
        planTitle: title,
        goal: goal,
        currentDay: 1,
        durationDays: subscription.type == SubscriptionType.monthly
            ? 30
            : planById(subscription.trainingPlanId ?? '')?.durationDays ?? 28,
        status: CoachAssignmentStatus.active,
        startedAtLabel: subscription.startedAt ?? subscription.endsAt,
      );
    }

    return clients.values.toList();
  }

  Future<void> refresh() => load(refresh: true);

  Future<void> acceptRequest(String requestId, {String? startedAt}) async {
    final result = await _plansRepository.acceptRequest(
      assignmentId: requestId,
      startedAt: startedAt,
    );
    result.when(
      success: (_) => load(refresh: true),
      failure: (error) =>
          _emitIfOpen(state.copyWith(errorMessage: error.message)),
    );
  }

  Future<void> rejectRequest(String requestId) async {
    final result = await _plansRepository.rejectRequest(requestId);
    result.when(
      success: (_) => load(refresh: true),
      failure: (error) =>
          _emitIfOpen(state.copyWith(errorMessage: error.message)),
    );
  }

  Future<void> acceptSubscription(
    String subscriptionId, {
    String? startedAt,
  }) async {
    final result = await _subscriptionsRepository.acceptCoachSubscription(
      subscriptionId: subscriptionId,
      startedAt: startedAt,
    );
    result.when(
      success: (_) => load(refresh: true),
      failure: (error) =>
          _emitIfOpen(state.copyWith(errorMessage: error.message)),
    );
  }

  Future<void> rejectSubscription(String subscriptionId) async {
    final result =
        await _subscriptionsRepository.rejectCoachSubscription(subscriptionId);
    result.when(
      success: (_) => load(refresh: true),
      failure: (error) =>
          _emitIfOpen(state.copyWith(errorMessage: error.message)),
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
      failure: (error) =>
          _emitIfOpen(state.copyWith(errorMessage: error.message)),
    );
  }

  Future<void> deletePlan(String planId) async {
    final result = await _plansRepository.deletePlan(planId);
    result.when(
      success: (_) => load(refresh: true),
      failure: (error) =>
          _emitIfOpen(state.copyWith(errorMessage: error.message)),
    );
  }

  Future<void> addMeal(String planId, CoachPlanMeal meal) async {
    final result = await _plansRepository.addMeal(planId, meal);
    result.when(
      success: (_) => load(refresh: true),
      failure: (error) =>
          _emitIfOpen(state.copyWith(errorMessage: error.message)),
    );
  }

  Future<void> addExercise(String planId, CoachPlanExercise exercise) async {
    final result = await _plansRepository.addExercise(planId, exercise);
    result.when(
      success: (_) => load(refresh: true),
      failure: (error) =>
          _emitIfOpen(state.copyWith(errorMessage: error.message)),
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
      success: (updated) => _emitIfOpen(state.copyWith(profile: updated)),
      failure: (error) =>
          _emitIfOpen(state.copyWith(errorMessage: error.message)),
    );
  }

  Future<void> deleteAccount(String password) async {
    final result = await _profileRepository.deleteCoachAccount(password);
    result.when(
      success: (_) => _emitIfOpen(state.copyWith(accountDeleted: true)),
      failure: (error) =>
          _emitIfOpen(state.copyWith(errorMessage: error.message)),
    );
  }
}
