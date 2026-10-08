import 'package:fitlink_user/core/apis/api_error_model.dart';
import 'package:fitlink_user/core/apis/api_result.dart';
import 'package:fitlink_user/core/constants/strings.dart';
import 'package:fitlink_user/core/networking/safe_api_call.dart';
import 'package:fitlink_user/features/subscriptions/data/models/subscription_models.dart';
import 'package:fitlink_user/features/subscriptions/data/services/subscriptions_services.dart';
import 'package:fitlink_user/features/subscriptions/domain/entities/subscription_entity.dart';
import 'package:fitlink_user/features/subscriptions/domain/repositories/subscriptions_repository.dart';

class SubscriptionsRepoImpl implements SubscriptionsRepository {
  SubscriptionsRepoImpl({required SubscriptionsServices subscriptionsServices})
      : _services = subscriptionsServices;

  final SubscriptionsServices _services;

  @override
  Future<ApiResult<List<SubscriptionEntity>>> listUserSubscriptions() async {
    final result = await safeApiCall(_services.listUserSubscriptions);
    return result.when(
      success: (response) =>
          ApiResult.success(_parseList(response.data['subscriptions'])),
      failure: ApiResult.failure,
    );
  }

  @override
  Future<ApiResult<SubscriptionEntity>> requestCoachSubscription({
    required String coachId,
    required SubscriptionType type,
    String? trainingPlanId,
  }) async {
    final result = await safeApiCall(
      () => _services.requestCoachSubscription(
        coachId,
        StoreSubscriptionRequestModel(
          type: type.name,
          trainingPlanId: trainingPlanId,
        ),
      ),
    );
    return result.when(
      success: (response) => _singleFrom(response.data),
      failure: ApiResult.failure,
    );
  }

  @override
  Future<ApiResult<List<SubscriptionEntity>>> listCoachSubscriptions() async {
    final result = await safeApiCall(_services.listCoachSubscriptions);
    return result.when(
      success: (response) =>
          ApiResult.success(_parseList(response.data['subscriptions'])),
      failure: ApiResult.failure,
    );
  }

  @override
  Future<ApiResult<SubscriptionEntity>> acceptCoachSubscription({
    required String subscriptionId,
    String? startedAt,
  }) async {
    final result = await safeApiCall(
      () => _services.acceptCoachSubscription(
        subscriptionId,
        AcceptSubscriptionRequestModel(startedAt: startedAt),
      ),
    );
    return result.when(
      success: (response) => _singleFrom(response.data),
      failure: ApiResult.failure,
    );
  }

  @override
  Future<ApiResult<SubscriptionEntity>> rejectCoachSubscription(
    String subscriptionId,
  ) async {
    final result = await safeApiCall(
      () => _services.rejectCoachSubscription(subscriptionId),
    );
    return result.when(
      success: (response) => _singleFrom(response.data),
      failure: ApiResult.failure,
    );
  }

  ApiResult<SubscriptionEntity> _singleFrom(Map<String, dynamic> data) {
    final json = data['subscription'];
    if (json is! Map) {
      return ApiResult.failure(
        ApiErrorModel(message: ApiErrorConstants.defaultError),
      );
    }
    return ApiResult.success(
      SubscriptionModel.fromJson(Map<String, dynamic>.from(json)).toEntity(),
    );
  }

  List<SubscriptionEntity> _parseList(dynamic raw) {
    if (raw is! List) return const [];
    return raw
        .whereType<Map>()
        .map(
          (item) => SubscriptionModel.fromJson(
            Map<String, dynamic>.from(item),
          ).toEntity(),
        )
        .toList();
  }
}
