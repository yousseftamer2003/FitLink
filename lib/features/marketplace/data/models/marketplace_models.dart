import 'package:fitlink_user/core/apis/json_converters.dart';
import 'package:fitlink_user/features/auth/data/models/specialization_model.dart';
import 'package:json_annotation/json_annotation.dart';

part 'marketplace_models.g.dart';

@JsonSerializable()
class CoachSkillModel {
  final String id;
  final String name;

  CoachSkillModel({required this.id, required this.name});

  factory CoachSkillModel.fromJson(Map<String, dynamic> json) =>
      _$CoachSkillModelFromJson(json);
}

@JsonSerializable()
class CertificateModel {
  final String id;
  final String title;
  final String? issuer;
  @JsonKey(name: 'image_url')
  final String? imageUrl;
  @JsonKey(name: 'is_verified')
  final bool isVerified;

  CertificateModel({
    required this.id,
    required this.title,
    this.issuer,
    this.imageUrl,
    this.isVerified = false,
  });

  factory CertificateModel.fromJson(Map<String, dynamic> json) =>
      _$CertificateModelFromJson(json);
}

@JsonSerializable()
class TransformationModel {
  final String id;
  final String? title;
  final String? description;
  @JsonKey(name: 'before_image_url')
  final String? beforeImageUrl;
  @JsonKey(name: 'after_image_url')
  final String? afterImageUrl;
  @JsonKey(name: 'display_order')
  final int? displayOrder;

  TransformationModel({
    required this.id,
    this.title,
    this.description,
    this.beforeImageUrl,
    this.afterImageUrl,
    this.displayOrder,
  });

  factory TransformationModel.fromJson(Map<String, dynamic> json) =>
      _$TransformationModelFromJson(json);
}

@JsonSerializable()
class CoachRatingModel {
  final String id;
  @JsonKey(name: 'coach_id')
  final String coachId;
  final int rating;
  final String? comment;
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @JsonKey(name: 'updated_at')
  final String? updatedAt;

  CoachRatingModel({
    required this.id,
    required this.coachId,
    required this.rating,
    this.comment,
    this.createdAt,
    this.updatedAt,
  });

  factory CoachRatingModel.fromJson(Map<String, dynamic> json) =>
      _$CoachRatingModelFromJson(json);
}

@JsonSerializable()
class PublicCoachProfileModel {
  final String? bio;
  @JsonKey(name: 'years_of_experience')
  final int? yearsOfExperience;
  @JsonKey(name: 'hourly_price', fromJson: jsonToDouble)
  final double? hourlyPrice;
  @JsonKey(name: 'monthly_price', fromJson: jsonToDouble)
  final double? monthlyPrice;
  @JsonKey(name: 'available_online')
  final bool? availableOnline;
  @JsonKey(name: 'available_in_person')
  final bool? availableInPerson;
  @JsonKey(name: 'availability_days')
  final String? availabilityDays;
  @JsonKey(name: 'intro_video_url')
  final String? introVideoUrl;
  final String? status;

  PublicCoachProfileModel({
    this.bio,
    this.yearsOfExperience,
    this.hourlyPrice,
    this.monthlyPrice,
    this.availableOnline,
    this.availableInPerson,
    this.availabilityDays,
    this.introVideoUrl,
    this.status,
  });

  factory PublicCoachProfileModel.fromJson(Map<String, dynamic> json) =>
      _$PublicCoachProfileModelFromJson(json);
}

@JsonSerializable()
class PublicCoachModel {
  final String id;
  @JsonKey(name: 'full_name')
  final String fullName;
  @JsonKey(name: 'profile_photo_url')
  final String? profilePhotoUrl;
  final String? gender;
  @JsonKey(name: 'country_id')
  final int? countryId;
  @JsonKey(name: 'city_id')
  final int? cityId;
  @JsonKey(name: 'hourly_price', fromJson: jsonToDouble)
  final double? hourlyPrice;
  @JsonKey(name: 'monthly_price', fromJson: jsonToDouble)
  final double? monthlyPrice;
  @JsonKey(name: 'average_rating', fromJson: jsonToDouble)
  final double? averageRating;
  @JsonKey(name: 'ratings_count', defaultValue: 0)
  final int ratingsCount;
  @JsonKey(name: 'user_rating')
  final CoachRatingModel? userRating;
  @JsonKey(defaultValue: <SpecializationModel>[])
  final List<SpecializationModel> specializations;
  @JsonKey(defaultValue: <CoachSkillModel>[])
  final List<CoachSkillModel> skills;
  @JsonKey(name: 'coach_profile')
  final PublicCoachProfileModel? coachProfile;
  @JsonKey(defaultValue: <CertificateModel>[])
  final List<CertificateModel> certificates;
  @JsonKey(defaultValue: <TransformationModel>[])
  final List<TransformationModel> transformations;

  PublicCoachModel({
    required this.id,
    required this.fullName,
    this.profilePhotoUrl,
    this.gender,
    this.countryId,
    this.cityId,
    this.hourlyPrice,
    this.monthlyPrice,
    this.averageRating,
    this.ratingsCount = 0,
    this.userRating,
    this.specializations = const [],
    this.skills = const [],
    this.coachProfile,
    this.certificates = const [],
    this.transformations = const [],
  });

  factory PublicCoachModel.fromJson(Map<String, dynamic> json) =>
      _$PublicCoachModelFromJson(json);
}

@JsonSerializable()
class HomeUserModel {
  final String id;
  @JsonKey(name: 'full_name')
  final String fullName;
  final String? goal;
  @JsonKey(name: 'experience_level')
  final String? experienceLevel;
  @JsonKey(name: 'height_cm')
  final double? heightCm;
  @JsonKey(name: 'weight_kg')
  final double? weightKg;
  @JsonKey(name: 'profile_photo_url')
  final String? profilePhotoUrl;

  HomeUserModel({
    required this.id,
    required this.fullName,
    this.goal,
    this.experienceLevel,
    this.heightCm,
    this.weightKg,
    this.profilePhotoUrl,
  });

  factory HomeUserModel.fromJson(Map<String, dynamic> json) =>
      _$HomeUserModelFromJson(json);
}

@JsonSerializable()
class HomeStatsModel {
  @JsonKey(name: 'active_coaches_count')
  final int activeCoachesCount;
  @JsonKey(name: 'active_plans_count')
  final int activePlansCount;

  HomeStatsModel({
    this.activeCoachesCount = 0,
    this.activePlansCount = 0,
  });

  factory HomeStatsModel.fromJson(Map<String, dynamic> json) =>
      _$HomeStatsModelFromJson(json);
}

@JsonSerializable(createFactory: false)
class StoreCoachRatingRequestModel {
  final int rating;
  final String? comment;

  StoreCoachRatingRequestModel({required this.rating, this.comment});

  Map<String, dynamic> toJson() => _$StoreCoachRatingRequestModelToJson(this);
}
