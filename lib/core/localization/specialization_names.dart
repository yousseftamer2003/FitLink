import 'package:fitlink_user/features/auth/domain/entities/specialization_entity.dart';
import 'package:flutter/widgets.dart';

/// Arabic labels for the specializations the API ships in English.
///
/// Specialization names are data, not translation keys: they arrive from the
/// backend, so switching the app language cannot translate them on its own.
/// The map below covers the names and slugs the app receives today; when a name
/// is not listed the API's own Arabic name is used, and when that is empty the
/// raw name is shown so new specializations never render blank.
class SpecializationNames {
  SpecializationNames._();

  /// Keyed by the normalized English name or slug.
  static const Map<String, String> arabic = {
    'fitness': 'لياقة بدنية',
    'general fitness': 'لياقة بدنية',
    'boxing': 'ملاكمة',
    'boxing fitness': 'لياقة الملاكمة',
    'kickboxing': 'كيك بوكسينج',
    'muay thai': 'مواي تاي',
    'mma': 'فنون قتالية مختلطة',
    'martial arts': 'فنون قتالية',
    'calisthenics': 'كاليسثينكس',
    'bodyweight training': 'تمارين وزن الجسم',
    'online coaching': 'تدريب أونلاين',
    'online training': 'تدريب أونلاين',
    'personal training': 'تدريب شخصي',
    'strength training': 'تدريب قوة',
    'strength': 'تدريب قوة',
    'strength and conditioning': 'قوة وإعداد بدني',
    'powerlifting': 'رفع الأثقال',
    'weightlifting': 'رفع الأثقال',
    'bodybuilding': 'كمال أجسام',
    'muscle gain': 'بناء عضلات',
    'hypertrophy': 'تضخيم عضلي',
    'body recomposition': 'إعادة تشكيل الجسم',
    'weight loss': 'خسارة وزن',
    'fat loss': 'خسارة دهون',
    'nutrition': 'تغذية',
    'nutrition and diet': 'تغذية وحميات',
    'diet': 'حمية',
    'meal planning': 'تخطيط وجبات',
    'yoga': 'يوجا',
    'pilates': 'بيلاتس',
    'mobility': 'حركة ومرونة',
    'stretching': 'إطالة',
    'flexibility': 'مرونة',
    'functional training': 'تدريب وظيفي',
    'hiit': 'تدريب عالي الكثافة',
    'cardio': 'كارديو',
    'running': 'جري',
    'cycling': 'دراجات',
    'swimming': 'سباحة',
    'crossfit': 'كروس فيت',
    'gymnastics': 'جمباز',
    'athletic performance': 'أداء رياضي',
    'sports performance': 'أداء رياضي',
    'football': 'كرة القدم',
    'basketball': 'كرة السلة',
    'tennis': 'تنس',
    'rehabilitation': 'تأهيل',
    'injury prevention': 'الوقاية من الإصابات',
    'core': 'عضلات الوسط',
    'home workouts': 'تمارين منزلية',
    'group training': 'تدريب جماعي',
    'womens fitness': 'لياقة للسيدات',
    'womens strength': 'قوة للسيدات',
    'senior fitness': 'لياقة لكبار السن',
    'prenatal': 'تدريب للحوامل',
    'postnatal': 'تدريب بعد الولادة',
    'wellness': 'صحة وعافية',
    'meditation': 'تأمل',
  };

  /// Looks up an Arabic label for [value], which may be a name or a slug.
  static String? arabicFor(String? value) {
    final key = _normalize(value);
    if (key == null) {
      return null;
    }
    return arabic[key];
  }

  /// The name to show for one specialization in the current language.
  static String label({
    required String name,
    String? nameAr,
    String? slug,
    required bool isArabic,
  }) {
    final fallback = name.trim();
    if (!isArabic) {
      return fallback;
    }
    final stored = nameAr?.trim();
    if (stored != null && stored.isNotEmpty) {
      return stored;
    }
    return arabicFor(slug) ?? arabicFor(fallback) ?? fallback;
  }

  /// Translates each name in a list of raw specialization names.
  static List<String> labels(Iterable<String> names, {required bool isArabic}) {
    return names
        .map((name) => label(name: name, isArabic: isArabic))
        .toList(growable: false);
  }

  /// Translates a string that already joins several specialization names with
  /// `·` or `,` (the API-backed coach cards build it that way).
  static String joinedText(String value, {required bool isArabic}) {
    if (!isArabic || value.trim().isEmpty) {
      return value;
    }
    final parts = value.split(RegExp(r'\s*[·,]\s*'));
    final translated = parts
        .map((part) => part.trim().isEmpty ? part : label(name: part, isArabic: true))
        .join(' · ');
    return translated;
  }

  static String? _normalize(String? value) {
    if (value == null) {
      return null;
    }
    final cleaned = value
        .trim()
        .toLowerCase()
        .replaceAll(RegExp(r'[_-]+'), ' ')
        .replaceAll(RegExp(r'\s+'), ' ')
        .replaceAll('&', 'and')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
    return cleaned.isEmpty ? null : cleaned;
  }
}

extension SpecializationLocalization on BuildContext {
  bool get isArabicUi => Localizations.localeOf(this).languageCode == 'ar';

  /// Arabic label for one specialization coming from the API.
  String specializationLabel(SpecializationEntity specialization) {
    return SpecializationNames.label(
      name: specialization.name,
      nameAr: specialization.nameAr,
      slug: specialization.slug,
      isArabic: isArabicUi,
    );
  }

  /// Arabic label for a raw specialization name or slug.
  String specializationName(String name, {String? nameAr, String? slug}) {
    return SpecializationNames.label(
      name: name,
      nameAr: nameAr,
      slug: slug,
      isArabic: isArabicUi,
    );
  }

  /// Arabic labels for a list of raw specialization names.
  List<String> specializationLabels(Iterable<String> names) {
    return SpecializationNames.labels(names, isArabic: isArabicUi);
  }

  /// Arabic labels for a string that already joins several names.
  String specializationJoined(String value) {
    return SpecializationNames.joinedText(value, isArabic: isArabicUi);
  }
}
