import 'package:fitlink_user/features/coach_profile/domain/models/verification_status.dart';

class CoachCertification {
  const CoachCertification({
    required this.title,
    required this.issuer,
    this.year,
  });

  final String title;
  final String issuer;
  final int? year;
}

class CoachTransformation {
  const CoachTransformation({
    required this.id,
    required this.caption,
    this.beforeImageUrl,
    this.afterImageUrl,
  });

  final String id;
  final String caption;
  final String? beforeImageUrl;
  final String? afterImageUrl;
}

class CoachAvailabilitySlot {
  const CoachAvailabilitySlot({
    required this.day,
    required this.timeRange,
    required this.isAvailable,
  });

  final String day;
  final String timeRange;
  final bool isAvailable;
}

class CoachProfileModel {
  const CoachProfileModel({
    required this.id,
    required this.name,
    required this.headline,
    required this.bio,
    required this.specializations,
    required this.experienceYears,
    required this.experienceSummary,
    required this.certifications,
    required this.languages,
    required this.monthlyPrice,
    required this.hourlyPrice,
    required this.transformations,
    required this.availability,
    required this.verificationStatus,
    required this.rating,
    required this.reviewCount,
    required this.clientCount,
    this.profileImageUrl,
    this.coverImageUrl,
  });

  final String id;
  final String name;
  final String headline;
  final String bio;
  final List<String> specializations;
  final int experienceYears;
  final String experienceSummary;
  final List<CoachCertification> certifications;
  final List<String> languages;
  final double monthlyPrice;
  final double hourlyPrice;
  final List<CoachTransformation> transformations;
  final List<CoachAvailabilitySlot> availability;
  final VerificationStatus verificationStatus;
  final double rating;
  final int reviewCount;
  final int clientCount;
  final String? profileImageUrl;
  final String? coverImageUrl;

  bool get isVerified => verificationStatus == VerificationStatus.verified;
}
