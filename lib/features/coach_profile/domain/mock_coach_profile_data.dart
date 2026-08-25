import 'package:fitlink_user/features/coach_profile/domain/models/coach_profile_model.dart';
import 'package:fitlink_user/features/coach_profile/domain/models/verification_status.dart';

class MockCoachProfileData {
  MockCoachProfileData._();

  static const _profiles = {
    '4': CoachProfileModel(
      id: '4',
      name: 'Coach Youssef',
      headline: 'Strength & Body Recomposition Specialist',
      bio:
          'Elite performance coach with 8+ years helping busy professionals build strength, lose fat, and move pain-free. My programs blend evidence-based training with accountability that fits your schedule — online or in-person.',
      specializations: [
        'Strength Training',
        'Body Recomposition',
        'Online Coaching',
        'Injury Prevention',
      ],
      experienceYears: 8,
      experienceSummary:
          'Former competitive powerlifter turned coach. Worked with 120+ clients across the GCC, from beginners to advanced athletes.',
      certifications: [
        CoachCertification(
          title: 'CSCS',
          issuer: 'NSCA',
          year: 2019,
        ),
        CoachCertification(
          title: 'Precision Nutrition L1',
          issuer: 'Precision Nutrition',
          year: 2020,
        ),
      ],
      languages: ['Arabic', 'English'],
      monthlyPrice: 299,
      hourlyPrice: 50,
      transformations: [
        CoachTransformation(
          id: 't1',
          caption: '12-week recomposition — 8kg fat loss, +4kg lean mass',
        ),
        CoachTransformation(
          id: 't2',
          caption: 'Post-injury return to lifting — 16 weeks',
        ),
      ],
      availability: [
        CoachAvailabilitySlot(day: 'Mon', timeRange: '6–9 PM', isAvailable: true),
        CoachAvailabilitySlot(day: 'Tue', timeRange: '6–9 PM', isAvailable: true),
        CoachAvailabilitySlot(day: 'Wed', timeRange: 'Off', isAvailable: false),
        CoachAvailabilitySlot(day: 'Thu', timeRange: '6–9 PM', isAvailable: true),
        CoachAvailabilitySlot(day: 'Fri', timeRange: '4–7 PM', isAvailable: true),
        CoachAvailabilitySlot(day: 'Sat', timeRange: '10 AM–2 PM', isAvailable: true),
        CoachAvailabilitySlot(day: 'Sun', timeRange: 'Off', isAvailable: false),
      ],
      verificationStatus: VerificationStatus.verified,
      rating: 4.9,
      reviewCount: 120,
      clientCount: 124,
    ),
    '1': CoachProfileModel(
      id: '1',
      name: 'Sarah Johnson',
      headline: 'Muscle Gain & HIIT Specialist',
      bio:
          'Certified strength coach focused on sustainable muscle building and metabolic conditioning for clients who want results without burning out.',
      specializations: ['Muscle Gain', 'HIIT', 'Women\'s Strength', 'Nutrition'],
      experienceYears: 6,
      experienceSummary:
          'Personal trainer since 2018. Specializes in hybrid online/in-person coaching for working professionals.',
      certifications: [
        CoachCertification(title: 'NASM-CPT', issuer: 'NASM', year: 2018),
      ],
      languages: ['English'],
      monthlyPrice: 249,
      hourlyPrice: 45,
      transformations: [],
      availability: [
        CoachAvailabilitySlot(day: 'Mon', timeRange: '7–10 AM', isAvailable: true),
        CoachAvailabilitySlot(day: 'Wed', timeRange: '7–10 AM', isAvailable: true),
        CoachAvailabilitySlot(day: 'Fri', timeRange: '7–10 AM', isAvailable: true),
        CoachAvailabilitySlot(day: 'Sat', timeRange: '9 AM–12 PM', isAvailable: true),
      ],
      verificationStatus: VerificationStatus.verified,
      rating: 4.9,
      reviewCount: 120,
      clientCount: 98,
    ),
    '5': CoachProfileModel(
      id: '5',
      name: 'Coach Amira',
      headline: 'Calisthenics Expert',
      bio:
          'Bodyweight mastery coach helping clients unlock skills from pull-ups to muscle-ups with safe progressions.',
      specializations: ['Calisthenics', 'Mobility', 'Online Coaching'],
      experienceYears: 4,
      experienceSummary:
          'Competitive calisthenics athlete coaching online clients across MENA since 2021.',
      certifications: [],
      languages: ['Arabic', 'English', 'French'],
      monthlyPrice: 199,
      hourlyPrice: 40,
      transformations: [],
      availability: [
        CoachAvailabilitySlot(day: 'Mon', timeRange: '5–8 PM', isAvailable: true),
        CoachAvailabilitySlot(day: 'Thu', timeRange: '5–8 PM', isAvailable: true),
      ],
      verificationStatus: VerificationStatus.pending,
      rating: 4.8,
      reviewCount: 94,
      clientCount: 67,
    ),
  };

  static CoachProfileModel getById(String id) {
    return _profiles[id] ?? _profiles['4']!;
  }
}
