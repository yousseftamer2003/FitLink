import 'package:fitlink_user/core/apis/api_error_model.dart';
import 'package:fitlink_user/core/apis/api_result.dart';
import 'package:fitlink_user/core/apis/pagination_meta.dart';
import 'package:fitlink_user/core/constants/strings.dart';
import 'package:fitlink_user/core/networking/safe_api_call.dart';
import 'package:fitlink_user/features/home/domain/models/coach_model.dart';
import 'package:fitlink_user/features/marketplace/data/mappers/public_coach_mapper.dart';
import 'package:fitlink_user/features/marketplace/data/models/marketplace_models.dart';
import 'package:fitlink_user/features/marketplace/data/services/marketplace_services.dart';
import 'package:fitlink_user/features/marketplace/domain/repositories/marketplace_repository.dart';
import 'package:fitlink_user/features/plans/data/models/plan_models.dart';

class MarketplaceRepoImpl implements MarketplaceRepository {
  MarketplaceRepoImpl({required MarketplaceServices marketplaceServices})
      : _services = marketplaceServices;

  final MarketplaceServices _services;

  @override
  Future<ApiResult<UserHomeData>> getHome() async {
    final result = await safeApiCall(_services.getHome);
    return result.when(
      success: (response) {
        final data = response.data;
        final userJson = data['user'];
        final statsJson = data['stats'];
        final user = userJson is Map
            ? HomeUserModel.fromJson(Map<String, dynamic>.from(userJson))
            : null;
        final stats = statsJson is Map
            ? HomeStatsModel.fromJson(Map<String, dynamic>.from(statsJson))
            : HomeStatsModel();
        final coaches = _parseCoaches(data['coaches'], featured: true);
        HomeTodayModel? today;
        if (data['today'] is Map) {
          today = HomeTodayModel.fromJson(
            Map<String, dynamic>.from(data['today'] as Map),
          );
        }
        return ApiResult.success(
          UserHomeData(
            userName: user?.fullName ?? 'there',
            goal: user?.goal,
            photoUrl: user?.profilePhotoUrl,
            activeCoachesCount: stats.activeCoachesCount,
            activePlansCount: stats.activePlansCount,
            coaches: coaches,
            today: today,
          ),
        );
      },
      failure: ApiResult.failure,
    );
  }

  @override
  Future<ApiResult<CoachPage>> listCoaches({
    String? search,
    int page = 1,
  }) async {
    final result = await safeApiCall(
      () => _services.listCoaches(search: search, page: page),
    );
    return result.when(
      success: (response) {
        final coaches = _parseCoaches(response.data['coaches']);
        final metaJson = response.data['meta'];
        final meta = metaJson is Map
            ? PaginationMeta.fromJson(Map<String, dynamic>.from(metaJson))
            : const PaginationMeta();
        return ApiResult.success(CoachPage(coaches: coaches, meta: meta));
      },
      failure: ApiResult.failure,
    );
  }

  @override
  Future<ApiResult<CoachDetailData>> getCoach(String coachId) async {
    final coachResult = await safeApiCall(() => _services.getCoach(coachId));
    return await coachResult.when(
      success: (response) async {
        final coachJson = response.data['coach'];
        if (coachJson is! Map) {
          return ApiResult.failure(
            ApiErrorModel(message: ApiErrorConstants.defaultError),
          );
        }
        final raw = PublicCoachModel.fromJson(
          Map<String, dynamic>.from(coachJson),
        );
        final plansResult = await safeApiCall(
          () => _services.listCoachPlans(coachId),
        );
        final plans = plansResult.when(
          success: (planResponse) => _parsePlans(planResponse.data['plans']),
          failure: (_) => <TrainingPlanModel>[],
        );
        return ApiResult.success(
          CoachDetailData(
            coach: raw.toCoachModel(),
            raw: raw,
            plans: plans,
          ),
        );
      },
      failure: (error) async => ApiResult.failure(error),
    );
  }

  @override
  Future<ApiResult<CoachDetailData>> rateCoach({
    required String coachId,
    required int rating,
    String? comment,
  }) async {
    final result = await safeApiCall(
      () => _services.rateCoach(
        coachId,
        StoreCoachRatingRequestModel(rating: rating, comment: comment),
      ),
    );
    return result.when(
      success: (_) => getCoach(coachId),
      failure: ApiResult.failure,
    );
  }

  List<CoachModel> _parseCoaches(dynamic raw, {bool featured = false}) {
    if (raw is! List) return const [];
    return raw
        .whereType<Map>()
        .map(
          (item) => PublicCoachModel.fromJson(
            Map<String, dynamic>.from(item),
          ).toCoachModel(featured: featured),
        )
        .toList();
  }

  List<TrainingPlanModel> _parsePlans(dynamic raw) {
    if (raw is! List) return const [];
    return raw
        .whereType<Map>()
        .map(
          (item) => TrainingPlanModel.fromJson(Map<String, dynamic>.from(item)),
        )
        .toList();
  }
}
