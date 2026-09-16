import 'package:fitlink_user/features/coach_profile/domain/models/coach_profile_model.dart';
import 'package:fitlink_user/features/coach_profile/domain/models/verification_status.dart';
import 'package:fitlink_user/features/home/domain/models/coach_model.dart';
import 'package:fitlink_user/features/marketplace/data/models/marketplace_models.dart';

extension PublicCoachMapping on PublicCoachModel {
  CoachModel toCoachModel({bool featured = false}) {
    final specialty = specializations.isNotEmpty
        ? specializations.map((s) => s.name).join(' · ')
        : (skills.isNotEmpty ? skills.map((s) => s.name).join(' · ') : 'Coach');
    final rating = averageRating ?? 0;
    final hourly = hourlyPrice ?? coachProfile?.hourlyPrice ?? monthlyPrice ?? 0;
    final online = coachProfile?.availableOnline == true;
    final inPerson = coachProfile?.availableInPerson == true;
    final serviceType = switch ((online, inPerson)) {
      (true, true) => 'Online & In-Person',
      (true, false) => 'Online',
      (false, true) => 'In-Person',
      _ => 'Online & In-Person',
    };

    return CoachModel(
      id: id,
      name: fullName,
      specialty: specialty,
      rating: rating,
      reviewCount: ratingsCount,
      pricePerHour: hourly,
      isVerified: certificates.any((c) => c.isVerified),
      isTopRated: rating >= 4.5 && ratingsCount > 0,
      isFeatured: featured,
      serviceType: serviceType,
      headline: coachProfile?.bio,
      bio: coachProfile?.bio,
      imageUrl: profilePhotoUrl,
    );
  }

  CoachProfileModel toProfileModel() {
    final days = (coachProfile?.availabilityDays ?? '')
        .split(',')
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();
    return CoachProfileModel(
      id: id,
      name: fullName,
      headline: specializations.isNotEmpty
          ? specializations.map((s) => s.name).join(' · ')
          : 'Certified coach',
      bio: coachProfile?.bio ?? 'This coach has not added a bio yet.',
      specializations: specializations.map((s) => s.name).toList(),
      experienceYears: coachProfile?.yearsOfExperience ?? 0,
      experienceSummary: skills.map((s) => s.name).join(', '),
      certifications: certificates
          .map(
            (c) => CoachCertification(
              title: c.title,
              issuer: c.issuer ?? 'Certificate',
            ),
          )
          .toList(),
      languages: const ['Arabic', 'English'],
      monthlyPrice: monthlyPrice ?? coachProfile?.monthlyPrice ?? 0,
      hourlyPrice: hourlyPrice ?? coachProfile?.hourlyPrice ?? 0,
      transformations: transformations
          .map(
            (t) => CoachTransformation(
              id: t.id,
              caption: t.title ?? t.description ?? 'Transformation',
              beforeImageUrl: t.beforeImageUrl,
              afterImageUrl: t.afterImageUrl,
            ),
          )
          .toList(),
      availability: days.isEmpty
          ? const []
          : days
              .map(
                (day) => CoachAvailabilitySlot(
                  day: day.toUpperCase(),
                  timeRange: 'Available',
                  isAvailable: true,
                ),
              )
              .toList(),
      verificationStatus: certificates.any((c) => c.isVerified)
          ? VerificationStatus.verified
          : VerificationStatus.pending,
      rating: averageRating ?? 0,
      reviewCount: ratingsCount,
      clientCount: ratingsCount,
      profileImageUrl: profilePhotoUrl,
    );
  }
}
