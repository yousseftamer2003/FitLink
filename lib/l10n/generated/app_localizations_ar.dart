// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get navHome => 'الرئيسية';

  @override
  String get navSearch => 'بحث';

  @override
  String get navCoaches => 'الكباتن';

  @override
  String get navProfile => 'حسابي';

  @override
  String get onboardingSkip => 'تخطي';

  @override
  String get onboardingNext => 'التالي';

  @override
  String get onboardingGetStarted => 'يلا نبدأ';

  @override
  String get onboardingPage1Title => 'رحلتك الرياضية\nتبدأ من هنا';

  @override
  String get onboardingPage1Subtitle => 'لاقي كوتش معتمد واتمرن على مزاجك.';

  @override
  String get onboardingStatCoaches => '+500 كوتش';

  @override
  String get onboardingStatArabWorld => 'العالم العربي';

  @override
  String get onboardingStatVerified => 'كباتن معتمدين';

  @override
  String get onboardingPage2Title => 'اتمرن مع كباتن\nمحترفين';

  @override
  String get onboardingPage2Subtitle => 'تدريب على أعلى مستوى ومظبوط على هدفك.';

  @override
  String get onboardingFeatureWorkoutTitle => 'خطط تمرين';

  @override
  String get onboardingFeatureWorkoutSubtitle => 'روتين معمول لك انت.';

  @override
  String get onboardingFeatureNutritionTitle => 'خطط تغذية';

  @override
  String get onboardingFeatureNutritionSubtitle => 'أكل يظبط أداءك.';

  @override
  String get onboardingFeatureFollowUpTitle => 'متابعة يومية';

  @override
  String get onboardingFeatureFollowUpSubtitle => 'كلم كوتشك في أي وقت.';

  @override
  String get onboardingPage3Title => 'ابقى كوتش';

  @override
  String get onboardingPage3Subtitle =>
      'كبّر شغلك في التدريب ووصل لآلاف العملاء في العالم العربي.';

  @override
  String get onboardingStatGrowRevenue => 'كبّر دخلك';

  @override
  String get onboardingStatManageClients => 'دير عملاءك';

  @override
  String get onboardingStatBuildBrand => 'ابني اسمك';

  @override
  String get roleChoosePath => 'اختار طريقك';

  @override
  String get roleQuestion => 'عايز تستخدم FitLink إزاي؟';

  @override
  String get roleClientTitle => 'أنا متدرب';

  @override
  String get roleClientSubtitle => 'لاقي كوتش وابدأ تتمرن.';

  @override
  String get roleCoachTitle => 'أنا كوتش';

  @override
  String get roleCoachSubtitle => 'دير عملاءك وكبّر شغلك.';

  @override
  String get roleContinue => 'كمّل';

  @override
  String get authAlreadyHaveAccount => 'عندك حساب بالفعل؟ ';

  @override
  String get authLogin => 'تسجيل الدخول';

  @override
  String get shareProfileLink => 'شير لينك ملفي';

  @override
  String get shareProfileSubject => 'ملفي على FitLink';

  @override
  String shareProfileMessage(String url) {
    return 'اتمرن معايا على FitLink: $url';
  }

  @override
  String get shareLinkCopied => 'تم نسخ اللينك';

  @override
  String get shareLinkUnavailable => 'لينك ملفك العام لسه مش جاهز.';

  @override
  String get currencyEgp => 'ج.م';

  @override
  String get languageToggleLabel => 'اللغة';

  @override
  String get authWelcomeBack => 'أهلاً بيك تاني';

  @override
  String get authSignInSubtitle => 'سجّل دخولك وكمّل رحلتك.';

  @override
  String get authPhoneNumber => 'رقم الموبايل';

  @override
  String get authPassword => 'كلمة المرور';

  @override
  String get authForgotPassword => 'نسيت كلمة المرور؟';

  @override
  String get authPasswordRecoveryUnavailable =>
      'استرجاع كلمة المرور لسه مش متاح. كلم الدعم لو محتاج مساعدة في الدخول.';

  @override
  String get authSignIn => 'دخول';

  @override
  String get authNoAccount => 'معندكش حساب؟ ';

  @override
  String get authRegister => 'سجّل';

  @override
  String get authEnterCredentials => 'ادخل رقم الموبايل وكلمة المرور.';

  @override
  String get homeBrowseBySpecialty => 'اتفرج حسب التخصص';

  @override
  String get homeSeeAll => 'شوف الكل';

  @override
  String get homeFeaturedCoaches => 'كباتن مميزين';

  @override
  String get homeTopRated => 'الأعلى تقييماً الأسبوع ده';

  @override
  String get homeSpecialtiesUnavailable => 'التخصصات مش متاحة لسه. جرب تاني.';

  @override
  String homeTodayDay(int day) {
    return 'النهاردة · يوم $day';
  }

  @override
  String homeMealsExercises(int meals, int exercises) {
    return '$meals وجبة · $exercises تمرين';
  }

  @override
  String get homeGoodMorning => 'صباح الخير،';

  @override
  String get authMale => 'ذكر';

  @override
  String get authFemale => 'أنثى';

  @override
  String get authGoalLoseWeight => 'خسارة وزن';

  @override
  String get authGoalBuildMuscle => 'بناء عضلات';

  @override
  String get authGoalStayFit => 'الحفاظ على اللياقة';

  @override
  String get authGoalEndurance => 'التحمل';

  @override
  String get authLevelBeginner => 'مبتدئ';

  @override
  String get authLevelIntermediate => 'متوسط';

  @override
  String get authLevelAdvanced => 'متقدم';

  @override
  String get authCreateAccount => 'إنشاء حساب';

  @override
  String get authCreateAccountSubtitle => 'انضم لأقوى مجتمع رياضي.';

  @override
  String get authFullName => 'الاسم بالكامل';

  @override
  String get authNameHint => 'الاسم';

  @override
  String get authEmail => 'البريد الإلكتروني';

  @override
  String get authConfirmPassword => 'تأكيد كلمة المرور';

  @override
  String get authGender => 'النوع';

  @override
  String get authSelectGender => 'اختار النوع';

  @override
  String get authDateOfBirth => 'تاريخ الميلاد';

  @override
  String get authHeightCm => 'الطول (سم)';

  @override
  String get authWeightKg => 'الوزن (كجم)';

  @override
  String get authGoal => 'الهدف';

  @override
  String get authSelectGoal => 'اختار هدفك';

  @override
  String get authExperienceLevel => 'مستوى الخبرة';

  @override
  String get authSelectExperience => 'اختار المستوى';

  @override
  String get authRegisterButton => 'سجّل';

  @override
  String get authFillRequired => 'من فضلك كمّل كل الحقول المطلوبة.';

  @override
  String get authPasswordsMismatch => 'كلمتين المرور مش متطابقين.';

  @override
  String get authAgreeTerms => 'لازم توافق على الشروط والأحكام.';

  @override
  String get authTermsAgreePrefix => 'موافق على ';

  @override
  String get authTermsAndConditions => 'الشروط والأحكام';

  @override
  String get authAnd => ' و ';

  @override
  String get authPrivacyPolicy => 'سياسة الخصوصية';

  @override
  String get authTermsSuffix => ' الخاصة بـ FitLink.';

  @override
  String get coachRegTitle => 'إنشاء حساب كابتن';

  @override
  String get coachRegSubtitle => 'ابعت ملفك للمراجعة من الإدارة.';

  @override
  String get coachRegNameHint => 'اسمك';

  @override
  String get coachRegEmailLabel => 'البريد الإلكتروني';

  @override
  String get coachRegBio => 'نبذة عنك';

  @override
  String get coachRegBioHint => 'احكي للعملاء عن تدريبك';

  @override
  String get coachRegYears => 'سنين الخبرة';

  @override
  String get coachRegMonthly => 'الاشتراك الشهري';

  @override
  String get coachRegSpecializations => 'التخصصات';

  @override
  String get coachRegSpecializationsHint => 'اختار مجال أو أكتر بتدرب فيه.';

  @override
  String get coachRegSpecializationsError =>
      'مش قادرين نحمّل التخصصات. اضغط للمحاولة تاني.';

  @override
  String get coachRegOnline => 'متاح أونلاين';

  @override
  String get coachRegInPerson => 'متاح حضورياً';

  @override
  String get coachRegCertificate => 'الشهادة';

  @override
  String get coachRegCertTitle => 'اسم الشهادة';

  @override
  String get coachRegCertTitleHint => 'مدرب شخصي معتمد';

  @override
  String get coachRegIssuer => 'الجهة المانحة';

  @override
  String get coachRegUploadImage => 'ارفع صورة';

  @override
  String get coachRegMissingFields =>
      'كمّل الاسم والرقم وكلمة المرور وارفع صورة الشهادة.';

  @override
  String get coachRegPickSpecialization => 'اختار تخصص واحد على الأقل.';

  @override
  String get coachRegPriceRequired => 'اكتب سعر الاشتراك الشهري.';

  @override
  String get coachRegSubmitted =>
      'تم إرسال التسجيل. حسابك مستني موافقة الإدارة.';

  @override
  String get plansTitle => 'الخطط والاشتراكات';

  @override
  String get plansEmpty => 'لسه مفيش اشتراكات أو خطط. اشترك من بروفايل كابتن.';

  @override
  String get plansSubscriptions => 'الاشتراكات';

  @override
  String get plansSubscriptionsHint =>
      'تدريب شهري وخطط جاهزة طلبتها من الكباتن.';

  @override
  String get plansNoSubscriptions => 'لسه مفيش اشتراكات.';

  @override
  String get plansActive => 'شغّال';

  @override
  String get commonMessage => 'رسالة';

  @override
  String get commonCoach => 'كابتن';

  @override
  String get plansPendingReview => 'مستني مراجعة الكابتن';

  @override
  String get plansPastRequests => 'الطلبات السابقة';

  @override
  String get plansAssigned => 'الخطط المسندة';

  @override
  String get plansNoAssignments => 'مفيش خطط مسندة شغالة.';

  @override
  String get commonPlan => 'خطة';

  @override
  String plansStatusDay(Object status, Object day) {
    return 'الحالة: $status · يوم $day';
  }

  @override
  String get plansRequests => 'طلبات الخطط';

  @override
  String get plansNoRequests => 'مفيش طلبات خطط معلقة.';

  @override
  String get plansPlanRequest => 'طلب خطة';

  @override
  String get plansDetails => 'تفاصيل الخطة';

  @override
  String get plansSummaryOnly => 'ملخص بس لحد ما الكابتن يوافق.';

  @override
  String commonDay(Object day) {
    return 'يوم $day';
  }

  @override
  String get plansMeals => 'الوجبات';

  @override
  String plansDayMeal(Object day, Object type) {
    return 'يوم $day · $type';
  }

  @override
  String get plansExercises => 'التمارين';

  @override
  String plansDayExercise(Object day, Object sets, Object reps) {
    return 'يوم $day · $sets×$reps';
  }

  @override
  String get wsSubDetails => 'تفاصيل الاشتراك';

  @override
  String get wsSubNotFound => 'الاشتراك مش موجود';

  @override
  String get wsSubType => 'النوع';

  @override
  String get wsSubOffering => 'العرض';

  @override
  String get wsSubPrice => 'السعر';

  @override
  String get wsSubClient => 'العميل';

  @override
  String get wsSubStatus => 'الحالة';

  @override
  String wsSubGoal(Object goal) {
    return 'الهدف: $goal';
  }

  @override
  String wsSubMonthlyUntil(Object date) {
    return 'التدريب الشهري شغال لحد $date.';
  }

  @override
  String wsSubPlanStatus(Object status) {
    return 'اشتراك الخطة ده $status.';
  }

  @override
  String get wsSubReadyMade => 'خطة جاهزة';

  @override
  String get wsSubMonthlyCoaching => 'تدريب أونلاين شهري';

  @override
  String get wsSubOnlineCoachingPlan => 'خطة تدريب أونلاين';

  @override
  String get wsSubAcceptMonthly =>
      'اقبل لتبدأ شهر تدريب أونلاين بالسعر المحفوظ.';

  @override
  String get wsSubAcceptPlan =>
      'اقبل لتحويل الخطة دي وفتح الوجبات والتمارين للعميل.';

  @override
  String get wsSubMessageClient => 'كلّم العميل';

  @override
  String get wsSubAcceptTitle => 'تقبل الاشتراك؟';

  @override
  String get wsSubRejectTitle => 'ترفض الاشتراك؟';

  @override
  String wsSubAcceptedFor(Object name) {
    return 'تم القبول لـ $name';
  }

  @override
  String get wsSubRejected => 'تم رفض الاشتراك';

  @override
  String wsSubRejectWillNot(Object name, Object title) {
    return '$name مش هيوصله $title.';
  }

  @override
  String wsSubAcceptPrompt(Object name, Object price) {
    return 'تبدأ شهر تدريب أونلاين مع $name بـ $price؟';
  }

  @override
  String get commonAccept => 'اقبل';

  @override
  String get commonReject => 'ارفض';

  @override
  String get commonCancel => 'إلغاء';

  @override
  String get wsSubTheEndDate => 'تاريخ النهاية';

  @override
  String get wsSubClientFallback => 'عميل';

  @override
  String get langEnglish => 'English';

  @override
  String get langArabic => 'العربية';

  @override
  String get commonMessages => 'الرسائل';

  @override
  String get commonNotifications => 'الإشعارات';

  @override
  String get commonDelete => 'حذف';

  @override
  String get commonSubmitting => 'جاري الإرسال…';

  @override
  String get statusPending => 'مستني';

  @override
  String get statusRejected => 'مرفوض';

  @override
  String get statusGetPlan => 'احصل على الخطة';

  @override
  String get profilePersonalInfo => 'المعلومات الشخصية';

  @override
  String get profileLanguage => 'اللغة';

  @override
  String get profileLanguageHint => 'اختار اللغة اللي التطبيق يظهر بيها.';

  @override
  String get profileDeleteAccount => 'حذف الحساب';

  @override
  String get profileDeleteAccountTitle => 'تحذف الحساب؟';

  @override
  String get profileDeleteAccountBody =>
      'ده هيمسح حسابك نهائي. اكتب كلمة المرور للتأكيد.';

  @override
  String get profileLogoutTitle => 'تسجيل الخروج؟';

  @override
  String get profileLogoutClientBody =>
      'هتحتاج تسجّل دخول تاني عشان توصل لحسابك.';

  @override
  String get profileLogoutCoachBody =>
      'هتحتاج تسجّل دخول تاني عشان توصل لمساحة الكابتن.';

  @override
  String get profileLogout => 'تسجيل الخروج';

  @override
  String get profileDeleteCoachTitle => 'تحذف حساب الكابتن؟';

  @override
  String get profileDeleteCoachBody => 'حذف الحساب هيتوصل بالـ API بعدين.';

  @override
  String get hubTitle => 'بروفايل الكابتن';

  @override
  String hubYearsSpecializations(Object years, Object specializations) {
    return '$years سنة · $specializations';
  }

  @override
  String get hubHourly => 'بالساعة';

  @override
  String get hubMonthly => 'شهري';

  @override
  String get hubOnline => 'أونلاين';

  @override
  String get hubInPerson => 'حضوري';

  @override
  String get hubCertificates => 'الشهادات';

  @override
  String hubCertLine(Object title, Object issuer) {
    return '$title · $issuer';
  }

  @override
  String get hubEditPublicProfile => 'تعديل البروفايل العام';

  @override
  String get hubSpecializations => 'التخصصات والمهارات';

  @override
  String get cpAbout => 'نبذة';

  @override
  String get cpSpecializations => 'التخصصات';

  @override
  String get cpExperience => 'الخبرة';

  @override
  String get cpCertifications => 'الشهادات';

  @override
  String get cpPlans => 'الخطط';

  @override
  String get cpRateThisCoach => 'قيّم الكابتن';

  @override
  String get cpPricing => 'الأسعار';

  @override
  String get cpTransformations => 'التحولات';

  @override
  String get cpAwaitingVerification => 'الكابتن ده مستني توثيق الهوية.';

  @override
  String get cpRatingHint =>
      'اضغط على النجوم عشان تختار التقييم. زر الإرسال هيظهر بعد ما تختار.';

  @override
  String get cpSubmitRating => 'أرسل التقييم';

  @override
  String cpYearsCoaching(Object years) {
    return '$years+ سنة تدريب';
  }

  @override
  String get cpTitle => 'بروفايل الكابتن';

  @override
  String get cpFavoritesUnavailable =>
      'المفضلة مش متاحة في النسخة دي من الـ API.';

  @override
  String get cpSharingUnavailable => 'المشاركة لسه مش متاحة.';

  @override
  String get cpBrowseReadyPlans => 'اتفرج على الخطط الجاهزة';

  @override
  String get cpOnlineCoaching => 'تدريب أونلاين';

  @override
  String get cpSubscribe => 'اشترك';

  @override
  String get cpReadyMadePlans => 'خطط جاهزة';

  @override
  String get commonViewAll => 'شوف الكل';

  @override
  String get chSubtitle => 'إدارة الخطط وطلبات الاشتراك والعملاء الشغالين.';

  @override
  String chPendingRequests(Object count, Object word) {
    return '$count $word مستنية';
  }

  @override
  String get chSubscriptionOne => 'اشتراك';

  @override
  String get chSubscriptionMany => 'اشتراكات';

  @override
  String get chEarningsSubtitle => 'تدريب شهري ومشتريات خطط';

  @override
  String get chActivePlans => 'خطط شغالة';

  @override
  String get chPendingSubscriptions => 'اشتراكات مستنية';

  @override
  String get chActiveClients => 'عملاء شغالين';

  @override
  String get chQuickActions => 'إجراءات سريعة';

  @override
  String get chCreatePlan => 'اعمل خطة';

  @override
  String get chRequests => 'الطلبات';

  @override
  String get chClients => 'العملاء';

  @override
  String get chEditProfile => 'تعديل البروفايل';

  @override
  String get chLatestRequests => 'آخر الطلبات';

  @override
  String get chNoPendingRequests =>
      'مفيش طلبات معلقة. الخطط المنشورة هتظهر هنا لما العملاء يطلبوها.';

  @override
  String chHelloCoach(Object name) {
    return 'أهلاً يا كابتن $name';
  }

  @override
  String chNotificationsUnread(Object count) {
    return 'الإشعارات، $count غير مقروء';
  }

  @override
  String get crNotFound => 'الطلب مش موجود';

  @override
  String get crDetails => 'تفاصيل الطلب';

  @override
  String get crPlanLabel => 'الخطة';

  @override
  String get crTheBrief => 'التفاصيل';

  @override
  String get crAcceptHint =>
      'العميل طلب الخطة دي. اقبلها عشان تسندها وتفتحله كل التفاصيل.';

  @override
  String get crAcceptTitle => 'تقبل الطلب ده؟';

  @override
  String crAssignedTo(Object name) {
    return 'تم الإسناد لـ $name';
  }

  @override
  String get crRejectTitle => 'ترفض الطلب ده؟';

  @override
  String get crRejected => 'تم رفض الطلب';

  @override
  String get commonAdd => 'ضيف';

  @override
  String get commonName => 'الاسم';

  @override
  String get commonEmail => 'البريد الإلكتروني';

  @override
  String get commonBio => 'نبذة';

  @override
  String get pdNotFound => 'الخطة مش موجودة';

  @override
  String get pdEditPlan => 'تعديل الخطة';

  @override
  String get pdNoDescription => 'لسه مفيش وصف.';

  @override
  String pdDays(Object days) {
    return '$days يوم';
  }

  @override
  String get pdNoExercises =>
      'لسه مفيش تمارين. ضيف اليوم والمجموعات والتكرارات والعضلة والأداة.';

  @override
  String pdExerciseLine(Object day, Object name) {
    return 'يوم $day · $name';
  }

  @override
  String get pdNoMeals => 'لسه مفيش وجبات. ضيف رقم اليوم والاسم ونوع الوجبة.';

  @override
  String pdMealLine(Object day, Object type) {
    return 'يوم $day · $type';
  }

  @override
  String pdMacros(Object calories, Object protein, Object carbs, Object fat) {
    return '$calories سعرة · بروتين $protein كارب $carbs دهون $fat';
  }

  @override
  String get pdNotes => 'ملاحظات';

  @override
  String get pdDeletePlan => 'حذف الخطة';

  @override
  String pdDeleteTitle(Object title) {
    return 'تحذف $title؟';
  }

  @override
  String get pdDeleteBody =>
      'ده هيشيل الخطة ووجباتها وتمارينها من مساحة الشغل.';

  @override
  String get pdAddMeal => 'ضيف وجبة';

  @override
  String get pdDayNumber => 'رقم اليوم';

  @override
  String get pdSaveMeal => 'احفظ الوجبة';

  @override
  String get pdAddExercise => 'ضيف تمرين';

  @override
  String get pdSaveExercise => 'احفظ التمرين';

  @override
  String get epTitle => 'تعديل بروفايل الكابتن';

  @override
  String get epSubtitle =>
      'الحقول دي مطابقة لـ API بروفايل الكابتن. الصورة وفيديو التعريف هيترفعوا بعدين.';

  @override
  String get epFullName => 'الاسم بالكامل';

  @override
  String get epPhone => 'رقم الموبايل';

  @override
  String get epYears => 'سنين الخبرة';

  @override
  String get epHourlyPrice => 'سعر الساعة';

  @override
  String get epMonthlyPrice => 'سعر الاشتراك الشهري';

  @override
  String get epAvailability => 'أيام الإتاحة';

  @override
  String get epSkills => 'المهارات (بفاصلة بينهم)';

  @override
  String get epSaveProfile => 'احفظ البروفايل';

  @override
  String get peTitlePriceRequired => 'العنوان والسعر مطلوبين.';

  @override
  String get peCreatePlan => 'اعمل خطة';

  @override
  String get peTitle => 'العنوان';

  @override
  String get peTitleHint => 'خسارة دهون في 4 أسابيع';

  @override
  String get pePrice => 'السعر';

  @override
  String get peDescription => 'الوصف';

  @override
  String get peDescriptionHint => 'الخطة دي فيها إيه';

  @override
  String get peGoal => 'الهدف';

  @override
  String get peGoalHint => 'خسارة وزن';

  @override
  String get peDuration => 'المدة (بالأيام)';

  @override
  String get peLevel => 'مستوى الخبرة';

  @override
  String get peLevelHint => 'مبتدئ';

  @override
  String get peNotes => 'ملاحظات';

  @override
  String get peNotesHint => 'ملاحظات تدريب داخلية';

  @override
  String get peStatus => 'الحالة';

  @override
  String get peSave => 'احفظ الخطة';

  @override
  String ntUnreadUpdates(Object count) {
    return '$count تحديث غير مقروء';
  }

  @override
  String get ntSubtitle => 'تحديثات الحجوزات والرسايل والدفع';

  @override
  String get ntFindCoach => 'لاقي كابتن';

  @override
  String get ntToday => 'النهاردة';

  @override
  String get ntEarlier => 'أقدم';

  @override
  String get ntEmptyAll =>
      'لما الكابتن يرد أو يأكد جلسة أو يوصلك دفع، هيظهر هنا.';

  @override
  String get ntEmptyMessages =>
      'مفيش تنبيهات رسايل دلوقتي. ردود الكباتن هتظهر في الفلتر ده.';

  @override
  String get commonBack => 'رجوع';

  @override
  String get ntMarkAllRead => 'علّم الكل كمقروء';

  @override
  String get ntMarkAsRead => 'علّمه كمقروء';

  @override
  String get profileEditTitle => 'تعديل البروفايل';

  @override
  String get profileEditSubtitle => 'حدّث صورتك وبياناتك الشخصية.';

  @override
  String get profileLocation => 'المكان';

  @override
  String get profileSaveChanges => 'احفظ التعديلات';

  @override
  String get profilePhotoLater => 'رفع الصور هيبقى متاح في تحديث بعدين.';

  @override
  String get ntNew => 'جديد';

  @override
  String get ntRead => 'مقروء';

  @override
  String get ntUnread => 'غير مقروء';

  @override
  String get ntBookingTag => 'حجز';

  @override
  String get ntMessagesTag => 'رسايل';

  @override
  String get ntPaymentTag => 'دفع';

  @override
  String get ntFitlinkTag => 'فيت لينك';

  @override
  String get ntJustNow => 'دلوقتي';

  @override
  String ntMinutesAgo(Object count) {
    return 'من $count د';
  }

  @override
  String ntHoursAgo(Object count) {
    return 'من $count س';
  }

  @override
  String get ntYesterday => 'امبارح';

  @override
  String ntDaysAgo(Object count) {
    return 'من $count يوم';
  }

  @override
  String get nfcReminders => 'التذكيرات';

  @override
  String get nfcAnnouncements => 'إعلانات';

  @override
  String get ntReminderTag => 'تذكير';

  @override
  String get ntEmptyReminders =>
      'مفيش تذكيرات دلوقتي. تذكير التمرين اليومي هيظهر هنا.';

  @override
  String get ntEmptyAnnouncements => 'مفيش إعلانات من فيت لينك دلوقتي.';

  @override
  String get mtBreakfast => 'فطار';

  @override
  String get mtLunch => 'غدا';

  @override
  String get mtDinner => 'عشا';

  @override
  String get mtSnack => 'سناك';

  @override
  String get mtPreWorkout => 'قبل التمرين';

  @override
  String get mtPostWorkout => 'بعد التمرين';

  @override
  String get mgChest => 'صدر';

  @override
  String get mgBack => 'ضهر';

  @override
  String get mgLegs => 'رجل';

  @override
  String get mgShoulders => 'كتف';

  @override
  String get mgArms => 'دراع';

  @override
  String get mgCore => 'وسط';

  @override
  String get mgFullBody => 'الجسم كله';

  @override
  String get eqBodyweight => 'وزن الجسم';

  @override
  String get eqDumbbell => 'دامبل';

  @override
  String get eqBar => 'بار';

  @override
  String get eqMachine => 'جهاز';

  @override
  String get eqNone => 'بدون';

  @override
  String get psDraft => 'مسودة';

  @override
  String get psArchived => 'مؤرشفة';

  @override
  String get filterAll => 'الكل';

  @override
  String pdExerciseMeta(
    Object sets,
    Object reps,
    Object rest,
    Object muscle,
    Object equipment,
  ) {
    return '$sets×$reps · راحة $rest ث · $muscle · $equipment';
  }

  @override
  String get ccSubtitle => 'الناس المسندين لخطة من خططك.';

  @override
  String get ccSearchHint => 'ابحث عن عميل بالاسم أو الهدف...';

  @override
  String ccShowingResults(Object query) {
    return 'نتايج البحث عن “$query”';
  }

  @override
  String get ccNoClients => 'مفيش عملاء مسندين';

  @override
  String get ccNoClientsBody =>
      'اقبل طلب خطة عشان تسند عميل. تقدر كمان تسند خطة بعدين من الـ API.';

  @override
  String get ccSearchTitle => 'ابحث عن عملاء';

  @override
  String get ccSearchFieldHint => 'الاسم أو الهدف أو الخطة';

  @override
  String get ccSearch => 'بحث';

  @override
  String get crqNoPending => 'مفيش طلبات معلقة';

  @override
  String get crqNoActive => 'مفيش اشتراكات شغالة';

  @override
  String get crqNoSubs => 'مفيش اشتراكات';

  @override
  String get crqNewHere => 'الطلبات الجديدة هتظهر هنا.';

  @override
  String get crqAcceptedHere => 'الاشتراكات المقبولة هتظهر هنا.';

  @override
  String get crqHistoryHere => 'سجل الاشتراكات هيظهر هنا.';

  @override
  String get cpwNoCerts => 'لسه مفيش شهادات مضافة.';

  @override
  String cpwCertLine(Object issuer, Object year) {
    return '$issuer · $year';
  }

  @override
  String get cpwGallerySoon => 'معرض التحولات قريب.';

  @override
  String get cpwBefore => 'قبل';

  @override
  String get cpwAfter => 'بعد';

  @override
  String get cpwMonthlyPlan => 'خطة تدريب شهري';

  @override
  String get cpwMonthlyPlanBody => 'بتشمل برنامج تدريبي ومتابعة ودعم بالشات';

  @override
  String cpwReviews(Object count) {
    return '$count تقييم';
  }

  @override
  String get cpwYears => 'سنين';

  @override
  String mccReviews(Object count) {
    return '($count تقييم)';
  }

  @override
  String mccViewProfileOf(Object name) {
    return 'شوف بروفايل $name';
  }

  @override
  String get mccViewProfile => 'شوف البروفايل';

  @override
  String mccScheduleWith(Object name) {
    return 'احجز مع $name';
  }

  @override
  String get mccVerified => 'موثّق';

  @override
  String get mccTopRated => 'الأعلى تقييماً';

  @override
  String mccRemoveSaved(Object name) {
    return 'شيل $name من المحفوظين';
  }

  @override
  String mccSave(Object name) {
    return 'احفظ $name';
  }

  @override
  String get trsSubtitle => 'على حسب تقييمات العملاء الأسبوع ده';

  @override
  String get trsTopPick => 'اختيارنا';

  @override
  String get trsViewCoach => 'شوف الكابتن';

  @override
  String srCoachesFound(Object count) {
    return 'لقينا $count كابتن';
  }

  @override
  String get srSubtitle => 'خبراء على أعلى مستوى يناسبوا أهدافك ومواعيدك.';

  @override
  String get srEmpty => 'مفيش كباتن مطابقين للبحث ده لسه.';

  @override
  String get srLoading => 'جاري التحميل…';

  @override
  String get srLoadMore => 'حمّل نتايج أكتر';

  @override
  String get srSpecialtiesUnavailable => 'التخصصات لسه مش متاحة. جرّب تاني.';

  @override
  String get chatLivePaused =>
      'التحديث المباشر واقف. الرسايل الجديدة بتتبعت عادي.';

  @override
  String chatSayHello(Object name) {
    return 'سلّم على $name';
  }

  @override
  String get chatPhotoTooLarge => 'الصور لازم تكون 5 ميجا أو أقل';

  @override
  String get chatPhoto => 'صورة';

  @override
  String chatSeen(Object time) {
    return '$time · اتقرأت';
  }

  @override
  String get chatSendPhoto => 'ابعت صورة';

  @override
  String get chatMessageHint => 'رسالة';

  @override
  String get chatSend => 'ابعت';

  @override
  String get convEmpty =>
      'لسه مفيش محادثات. الرسايل بتفتح بعد ما الكابتن يقبل اشتراكك.';

  @override
  String get convNoMessages => 'لسه مفيش رسايل';

  @override
  String get convChat => 'محادثة';

  @override
  String get convUnpin => 'شيل التثبيت';

  @override
  String get convPin => 'ثبّت';

  @override
  String get chatErrLoadAccount => 'مش قادرين نحمّل حسابك';

  @override
  String get chatErrOpenChat => 'مش قادرين نفتح المحادثة';

  @override
  String get chatErrTooLong => 'الرسالة لازم تكون 5000 حرف أو أقل';

  @override
  String get chatErrNoSubscription => 'افتح المحادثة دي من اشتراك شغال';

  @override
  String cwDays(Object days) {
    return '$days يوم';
  }

  @override
  String cwPlanMeta(Object exercises, Object meals) {
    return '$exercises تمرين · $meals وجبة';
  }

  @override
  String get cwNewRequest => 'طلب جديد';

  @override
  String get cwPlanDay => 'يوم الخطة';

  @override
  String get cwGoal => 'الهدف';

  @override
  String get pwActivePlans => 'خطط شغالة';

  @override
  String get pwWorkoutsDone => 'تمارين خلصتها';

  @override
  String get pwTrainingTime => 'وقت التدريب';

  @override
  String get pwAccountSettings => 'إعدادات الحساب';

  @override
  String get sePopularGoals => 'أهداف مشهورة';

  @override
  String get seRecentSearches => 'بحثك الأخير';

  @override
  String get seClearAll => 'امسح الكل';

  @override
  String get seTrendingCoaches => 'كباتن تريند';

  @override
  String get sePrompt => 'ابحث عشان تشوف الكباتن المناسبين.';

  @override
  String get seFieldHint => 'ابحث عن كباتن أو تخصصات...';

  @override
  String get seRecentEmpty => 'بحثك الأخير هيظهر هنا.';

  @override
  String get csFindCoach => 'لاقي الكابتن بتاعك';

  @override
  String get csNoMatch => 'مفيش كباتن مطابقين للفلتر ده لسه.';

  @override
  String csCount(Object count) {
    return '$count كابتن جاهزين يدربوك — اضغط على العرض اللي يناسبك.';
  }

  @override
  String get csNoCoaches => 'مفيش كباتن في الفلتر ده';

  @override
  String get csNoCoachesBody =>
      'جرّب تخصص تاني، أو اتفرج على الكل واحفظ الكباتن اللي عرضهم عاجبك.';

  @override
  String get csShowAll => 'اعرض كل الكباتن';

  @override
  String get hsCoaches => 'كباتن';

  @override
  String get hsPlans => 'خطط';

  @override
  String get hsLive => 'شغال';

  @override
  String get hsMarketplace => 'السوق';

  @override
  String get scMonthlyCoaching => 'تدريب شهري';

  @override
  String get scReadyPlan => 'خطة جاهزة';

  @override
  String scActiveUntil(Object date) {
    return 'شغال لحد $date';
  }

  @override
  String get subMonthlyCoaching => 'تدريب شهري';

  @override
  String get subReadyPlan => 'خطة جاهزة';

  @override
  String subUntil(Object date) {
    return 'لحد $date';
  }

  @override
  String get cplansTitle => 'خطط التدريب';

  @override
  String get cplansSubtitle =>
      'انشر خطط العملاء يطلبوها. ضيف الوجبات والتمارين بعد ما تحفظ المسودة.';

  @override
  String get cplansEmpty => 'لسه مفيش خطط';

  @override
  String get cplansEmptyBody =>
      'اعمل خطة بعنوان وسعر، وبعدين ضيف الوجبات والتمارين.';

  @override
  String get fpTitle => 'نسيت كلمة المرور؟';

  @override
  String get fpSubtitle =>
      'ولا يهمك! اكتب بريدك وإحنا هنبعتلك لينك لتعيين كلمة المرور.';

  @override
  String get fpSendLink => 'ابعت اللينك';

  @override
  String get fpBackToLogin => 'رجوع لتسجيل الدخول';

  @override
  String crReviews(Object rating, Object count) {
    return '$rating ($count تقييم)';
  }

  @override
  String get crCoachPhoto => 'صورة الكابتن';

  @override
  String get fcPhotoPlaceholder => 'صورة';

  @override
  String fcSpecialist(Object name) {
    return 'تخصص: $name';
  }

  @override
  String get fcBookNow => 'احجز دلوقتي';

  @override
  String get homeTodayPlan => 'خطة النهاردة';

  @override
  String get homeSpecialtiesError =>
      'مش قادرين نحمّل التخصصات. اضغط للمحاولة تاني.';

  @override
  String get homeNoCoaches => 'لسه مفيش كباتن معروضين.';

  @override
  String get nfcAll => 'الكل';

  @override
  String get nfcMessages => 'الرسايل';

  @override
  String get spsTitle => 'اتفرج حسب التخصص';

  @override
  String get spsSubtitle => 'اختار تخصص أو أكتر عشان تلاقي كباتن مناسبين.';

  @override
  String get spsShow => 'اعرض الكباتن';

  @override
  String get spsError => 'اختار تخصص واحد على الأقل.';

  @override
  String get bfTopRated => 'الأعلى تقييماً';

  @override
  String get bfOnline => 'أونلاين';

  @override
  String get bfInPerson => 'حضوري';

  @override
  String get navSubs => 'الاشتراكات';

  @override
  String get rpTitle => 'تعيين كلمة المرور';

  @override
  String get rpNew => 'كلمة المرور الجديدة';

  @override
  String get rpConfirm => 'أكد كلمة المرور الجديدة';

  @override
  String get otpTitle => 'أكد رقمك';

  @override
  String get otpSentPrefix => 'بعتنا كود على ';

  @override
  String get otpDidntReceive => 'مجالكش الكود؟';

  @override
  String otpResend(Object seconds) {
    return 'ابعت الكود تاني بعد $seconds ث';
  }

  @override
  String get otpVerify => 'أكد الكود';

  @override
  String get postCtaTitle => 'انشر احتياجك التدريبي';

  @override
  String get postCtaBody =>
      'اوصف أهدافك — الكباتن هيبعتولك عروض مخصوصة، زي Upwork.';

  @override
  String get postCtaButton => 'انشر';

  @override
  String get offerBadge => 'خصم 20%';

  @override
  String get offerTitle => 'أول شهر مع كابتن برو';

  @override
  String get offerSubtitle => 'لفترة محدودة — اضغط عشان تاخده';

  @override
  String get authOrContinue => 'أو كمّل بـ';

  @override
  String get authContinueWithGoogle => 'المتابعة باستخدام جوجل';

  @override
  String get authPleaseWait => 'استنى شوية...';

  @override
  String get pwdRuleLength => '8 حروف على الأقل';

  @override
  String get pwdRuleUpper => 'حرف كبير ورقم على الأقل';

  @override
  String catCoaches(Object count) {
    return '$count كابتن';
  }

  @override
  String get cpAvailability => 'الإتاحة';

  @override
  String get commonRetry => 'إعادة المحاولة';

  @override
  String get commonLoadingBrand => 'جاري تحميل FitLink…';

  @override
  String commonDays(Object count) {
    return '$count يوم';
  }

  @override
  String get commonTrainingPlan => 'خطة تدريب';

  @override
  String get commonClient => 'عميل';

  @override
  String get commonCertificate => 'شهادة';

  @override
  String get commonTransformation => 'تحول';

  @override
  String get commonAvailable => 'متاح';

  @override
  String get commonChat => 'محادثة';

  @override
  String get commonStatusCompleted => 'مكتمل';

  @override
  String get commonStatusCancelled => 'ملغي';

  @override
  String get commonStatusPending => 'قيد المراجعة';

  @override
  String get homeMotivationLabel => 'تحفيز النهاردة';

  @override
  String get homeMotivationQuote =>
      '«النجاح مش دايمًا عن العظمة، هو عن الاستمرارية.»';

  @override
  String get homeMotivationAttribution => '— دوين جونسون';

  @override
  String get ntAllCaughtUp => 'كل حاجة تمام، مفيش جديد';

  @override
  String get cpNoPublicPlans =>
      'الكابتن ده لسه منشر خطط. تقدر تشترك في التدريب الأونلاين الشهري من تحت.';

  @override
  String get cpReadyPlansBody =>
      'اشتري خطة منشورة بسعرها. الوجبات والتمارين بتفتح بعد ما الكابتن يقبل.';

  @override
  String cpMonthlyOrHourly(Object price) {
    return 'أو $price/الساعة';
  }

  @override
  String planPriceDuration(Object price, Object days) {
    return '$price · $days يوم';
  }

  @override
  String get pePriceRequired =>
      'السعر مطلوب. سيبها مسودة لحد ما الوجبات والتمارين تخلص، وبعدين خلي حالتها شغّالة.';

  @override
  String crAssignBody(Object plan, Object name) {
    return 'ده هيسند $plan لـ $name ويلغي إسناده الشغال القديم.';
  }

  @override
  String crRejectBody(Object name, Object plan) {
    return '$name مش هيتسندله $plan. مفيش رجوع في التطبيق.';
  }

  @override
  String wsSubAssignPrompt(Object title, Object name) {
    return 'تسند $title لـ $name؟ ده هيلغي خطته الشغالة القديمة.';
  }

  @override
  String get profileSaved => 'تم حفظ البروفايل.';

  @override
  String get cpRatingSaved => 'تم حفظ التقييم.';

  @override
  String get cpMonthlyRequested =>
      'تم إرسال طلب التدريب الشهري. الكابتن هيقبل أو يرفض.';

  @override
  String get cpPlanRequested =>
      'تم إرسال طلب الاشتراك في الخطة. تابعها في خططي.';

  @override
  String get cpBioEmpty => 'الكابتن ده لسه مضافش نبذة.';

  @override
  String get cpCertifiedCoach => 'كابتن معتمد';

  @override
  String get bfOnlineAndInPerson => 'أونلاين وحضوري';

  @override
  String get seGoalBuildMuscle => 'بناء عضلات';

  @override
  String get seGoalLoseWeight => 'خسارة وزن';

  @override
  String get seGoalStayFit => 'الحفاظ على اللياقة';

  @override
  String get seGoalEndurance => 'التحمل';

  @override
  String get seGoalCalisthenics => 'كاليسثينكس';

  @override
  String get seGoalBoxing => 'ملاكمة';

  @override
  String get errNoInternet =>
      'مفيش اتصال بالإنترنت. اتأكد من الشبكة وجرب تاني.';

  @override
  String get errTimeout => 'الطلب خد وقت طويل. جرب تاني.';

  @override
  String get errUnauthorized => 'انتهت جلستك. سجّل دخول تاني.';

  @override
  String get errForbidden => 'مش مسموح لك بالوصول لده.';

  @override
  String get errNotFound => 'مش قادرين نلاقي اللي طلبته.';

  @override
  String get errGeneric => 'حصلت مشكلة. جرب تاني.';

  @override
  String get errTooManyRequests => 'طلبات كتير. استنى شوية وجرب تاني.';

  @override
  String get errCancel => 'الطلب اتلغى.';

  @override
  String get errBadRequest => 'مش قادرين نكمل الطلب.';

  @override
  String get errServer => 'في مشكلة في السيرفر. جرب تاني.';

  @override
  String get profileMember => 'عضو';

  @override
  String get seEmptyTitle => 'ابحث عن كابتنك المناسب';

  @override
  String get seEmptyBody =>
      'اكتب اسم كابتن أو اختار هدف من فوق، وإحنا هنوصلك للكابتن اللي يناسبك.';

  @override
  String get seBrowseCoaches => 'تصفح الكباتن';

  @override
  String get authOrFillDetails => 'أو كمّل بياناتك بنفسك';

  @override
  String get profileCompleteTitle => 'كمّل بياناتك';

  @override
  String get profileCompleteSubtitle => 'شوية بيانات ونقدر نجهزلك خطتك.';

  @override
  String get profileCompleteSave => 'احفظ وكمّل';
}
