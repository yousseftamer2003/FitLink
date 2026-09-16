// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'marketplace_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CoachSkillModel _$CoachSkillModelFromJson(Map<String, dynamic> json) =>
    CoachSkillModel(id: json['id'] as String, name: json['name'] as String);

Map<String, dynamic> _$CoachSkillModelToJson(CoachSkillModel instance) =>
    <String, dynamic>{'id': instance.id, 'name': instance.name};

CertificateModel _$CertificateModelFromJson(Map<String, dynamic> json) =>
    CertificateModel(
      id: json['id'] as String,
      title: json['title'] as String,
      issuer: json['issuer'] as String?,
      imageUrl: json['image_url'] as String?,
      isVerified: json['is_verified'] as bool? ?? false,
    );

Map<String, dynamic> _$CertificateModelToJson(CertificateModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'issuer': instance.issuer,
      'image_url': instance.imageUrl,
      'is_verified': instance.isVerified,
    };

TransformationModel _$TransformationModelFromJson(Map<String, dynamic> json) =>
    TransformationModel(
      id: json['id'] as String,
      title: json['title'] as String?,
      description: json['description'] as String?,
      beforeImageUrl: json['before_image_url'] as String?,
      afterImageUrl: json['after_image_url'] as String?,
      displayOrder: (json['display_order'] as num?)?.toInt(),
    );

Map<String, dynamic> _$TransformationModelToJson(
  TransformationModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'description': instance.description,
  'before_image_url': instance.beforeImageUrl,
  'after_image_url': instance.afterImageUrl,
  'display_order': instance.displayOrder,
};

CoachRatingModel _$CoachRatingModelFromJson(Map<String, dynamic> json) =>
    CoachRatingModel(
      id: json['id'] as String,
      coachId: json['coach_id'] as String,
      rating: (json['rating'] as num).toInt(),
      comment: json['comment'] as String?,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
    );

Map<String, dynamic> _$CoachRatingModelToJson(CoachRatingModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'coach_id': instance.coachId,
      'rating': instance.rating,
      'comment': instance.comment,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };

PublicCoachProfileModel _$PublicCoachProfileModelFromJson(
  Map<String, dynamic> json,
) => PublicCoachProfileModel(
  bio: json['bio'] as String?,
  yearsOfExperience: (json['years_of_experience'] as num?)?.toInt(),
  hourlyPrice: jsonToDouble(json['hourly_price']),
  monthlyPrice: jsonToDouble(json['monthly_price']),
  availableOnline: json['available_online'] as bool?,
  availableInPerson: json['available_in_person'] as bool?,
  availabilityDays: json['availability_days'] as String?,
  introVideoUrl: json['intro_video_url'] as String?,
  status: json['status'] as String?,
);

Map<String, dynamic> _$PublicCoachProfileModelToJson(
  PublicCoachProfileModel instance,
) => <String, dynamic>{
  'bio': instance.bio,
  'years_of_experience': instance.yearsOfExperience,
  'hourly_price': instance.hourlyPrice,
  'monthly_price': instance.monthlyPrice,
  'available_online': instance.availableOnline,
  'available_in_person': instance.availableInPerson,
  'availability_days': instance.availabilityDays,
  'intro_video_url': instance.introVideoUrl,
  'status': instance.status,
};

PublicCoachModel _$PublicCoachModelFromJson(
  Map<String, dynamic> json,
) => PublicCoachModel(
  id: json['id'] as String,
  fullName: json['full_name'] as String,
  profilePhotoUrl: json['profile_photo_url'] as String?,
  gender: json['gender'] as String?,
  countryId: (json['country_id'] as num?)?.toInt(),
  cityId: (json['city_id'] as num?)?.toInt(),
  hourlyPrice: jsonToDouble(json['hourly_price']),
  monthlyPrice: jsonToDouble(json['monthly_price']),
  averageRating: jsonToDouble(json['average_rating']),
  ratingsCount: (json['ratings_count'] as num?)?.toInt() ?? 0,
  userRating: json['user_rating'] == null
      ? null
      : CoachRatingModel.fromJson(json['user_rating'] as Map<String, dynamic>),
  specializations:
      (json['specializations'] as List<dynamic>?)
          ?.map((e) => SpecializationModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      [],
  skills:
      (json['skills'] as List<dynamic>?)
          ?.map((e) => CoachSkillModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      [],
  coachProfile: json['coach_profile'] == null
      ? null
      : PublicCoachProfileModel.fromJson(
          json['coach_profile'] as Map<String, dynamic>,
        ),
  certificates:
      (json['certificates'] as List<dynamic>?)
          ?.map((e) => CertificateModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      [],
  transformations:
      (json['transformations'] as List<dynamic>?)
          ?.map((e) => TransformationModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      [],
);

Map<String, dynamic> _$PublicCoachModelToJson(PublicCoachModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'full_name': instance.fullName,
      'profile_photo_url': instance.profilePhotoUrl,
      'gender': instance.gender,
      'country_id': instance.countryId,
      'city_id': instance.cityId,
      'hourly_price': instance.hourlyPrice,
      'monthly_price': instance.monthlyPrice,
      'average_rating': instance.averageRating,
      'ratings_count': instance.ratingsCount,
      'user_rating': instance.userRating,
      'specializations': instance.specializations,
      'skills': instance.skills,
      'coach_profile': instance.coachProfile,
      'certificates': instance.certificates,
      'transformations': instance.transformations,
    };

HomeUserModel _$HomeUserModelFromJson(Map<String, dynamic> json) =>
    HomeUserModel(
      id: json['id'] as String,
      fullName: json['full_name'] as String,
      goal: json['goal'] as String?,
      experienceLevel: json['experience_level'] as String?,
      heightCm: (json['height_cm'] as num?)?.toDouble(),
      weightKg: (json['weight_kg'] as num?)?.toDouble(),
      profilePhotoUrl: json['profile_photo_url'] as String?,
    );

Map<String, dynamic> _$HomeUserModelToJson(HomeUserModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'full_name': instance.fullName,
      'goal': instance.goal,
      'experience_level': instance.experienceLevel,
      'height_cm': instance.heightCm,
      'weight_kg': instance.weightKg,
      'profile_photo_url': instance.profilePhotoUrl,
    };

HomeStatsModel _$HomeStatsModelFromJson(Map<String, dynamic> json) =>
    HomeStatsModel(
      activeCoachesCount: (json['active_coaches_count'] as num?)?.toInt() ?? 0,
      activePlansCount: (json['active_plans_count'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$HomeStatsModelToJson(HomeStatsModel instance) =>
    <String, dynamic>{
      'active_coaches_count': instance.activeCoachesCount,
      'active_plans_count': instance.activePlansCount,
    };

Map<String, dynamic> _$StoreCoachRatingRequestModelToJson(
  StoreCoachRatingRequestModel instance,
) => <String, dynamic>{'rating': instance.rating, 'comment': instance.comment};
