import 'package:fitlink_user/core/apis/api_result.dart';
import 'package:fitlink_user/core/apis/pagination_meta.dart';
import 'package:fitlink_user/features/home/domain/models/coach_model.dart';
import 'package:fitlink_user/features/marketplace/data/models/marketplace_models.dart';
import 'package:fitlink_user/features/plans/data/models/plan_models.dart';

class UserHomeData {
  const UserHomeData({
    required this.userName,
    required this.goal,
    required this.activeCoachesCount,
    required this.activePlansCount,
    required this.coaches,
    this.photoUrl,
    this.today,
  });

  final String userName;
  final String? goal;
  final String? photoUrl;
  final int activeCoachesCount;
  final int activePlansCount;
  final List<CoachModel> coaches;
  final HomeTodayModel? today;
}

class CoachPage {
  const CoachPage({required this.coaches, required this.meta});

  final List<CoachModel> coaches;
  final PaginationMeta meta;
}

class CoachDetailData {
  const CoachDetailData({
    required this.coach,
    required this.raw,
    required this.plans,
  });

  final CoachModel coach;
  final PublicCoachModel raw;
  final List<TrainingPlanModel> plans;
}

abstract class MarketplaceRepository {
  Future<ApiResult<UserHomeData>> getHome();

  Future<ApiResult<CoachPage>> listCoaches({String? search, int page = 1});

  Future<ApiResult<CoachDetailData>> getCoach(String coachId);

  Future<ApiResult<CoachDetailData>> rateCoach({
    required String coachId,
    required int rating,
    String? comment,
  });
}
