import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navSearch.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get navSearch;

  /// No description provided for @navCoaches.
  ///
  /// In en, this message translates to:
  /// **'Coaches'**
  String get navCoaches;

  /// No description provided for @navProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get navProfile;

  /// No description provided for @onboardingSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get onboardingSkip;

  /// No description provided for @onboardingNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get onboardingNext;

  /// No description provided for @onboardingGetStarted.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get onboardingGetStarted;

  /// No description provided for @onboardingPage1Title.
  ///
  /// In en, this message translates to:
  /// **'Your Fitness Journey\nStarts Here'**
  String get onboardingPage1Title;

  /// No description provided for @onboardingPage1Subtitle.
  ///
  /// In en, this message translates to:
  /// **'Find certified coaches across the Arab world and train on your terms.'**
  String get onboardingPage1Subtitle;

  /// No description provided for @onboardingStatCoaches.
  ///
  /// In en, this message translates to:
  /// **'500+ Coaches'**
  String get onboardingStatCoaches;

  /// No description provided for @onboardingStatArabWorld.
  ///
  /// In en, this message translates to:
  /// **'Arab World'**
  String get onboardingStatArabWorld;

  /// No description provided for @onboardingStatVerified.
  ///
  /// In en, this message translates to:
  /// **'Verified Pros'**
  String get onboardingStatVerified;

  /// No description provided for @onboardingPage2Title.
  ///
  /// In en, this message translates to:
  /// **'Work with Professional\nCoaches'**
  String get onboardingPage2Title;

  /// No description provided for @onboardingPage2Subtitle.
  ///
  /// In en, this message translates to:
  /// **'Elite training tailored to your goals.'**
  String get onboardingPage2Subtitle;

  /// No description provided for @onboardingFeatureWorkoutTitle.
  ///
  /// In en, this message translates to:
  /// **'Workout Plans'**
  String get onboardingFeatureWorkoutTitle;

  /// No description provided for @onboardingFeatureWorkoutSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Routines built for you.'**
  String get onboardingFeatureWorkoutSubtitle;

  /// No description provided for @onboardingFeatureNutritionTitle.
  ///
  /// In en, this message translates to:
  /// **'Nutrition Plans'**
  String get onboardingFeatureNutritionTitle;

  /// No description provided for @onboardingFeatureNutritionSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Fuel for performance.'**
  String get onboardingFeatureNutritionSubtitle;

  /// No description provided for @onboardingFeatureFollowUpTitle.
  ///
  /// In en, this message translates to:
  /// **'Daily Follow-up'**
  String get onboardingFeatureFollowUpTitle;

  /// No description provided for @onboardingFeatureFollowUpSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Chat with your coach.'**
  String get onboardingFeatureFollowUpSubtitle;

  /// No description provided for @onboardingPage3Title.
  ///
  /// In en, this message translates to:
  /// **'Become a Coach'**
  String get onboardingPage3Title;

  /// No description provided for @onboardingPage3Subtitle.
  ///
  /// In en, this message translates to:
  /// **'Grow your fitness business and reach thousands of clients across the Arab world.'**
  String get onboardingPage3Subtitle;

  /// No description provided for @onboardingStatGrowRevenue.
  ///
  /// In en, this message translates to:
  /// **'Grow Revenue'**
  String get onboardingStatGrowRevenue;

  /// No description provided for @onboardingStatManageClients.
  ///
  /// In en, this message translates to:
  /// **'Manage Clients'**
  String get onboardingStatManageClients;

  /// No description provided for @onboardingStatBuildBrand.
  ///
  /// In en, this message translates to:
  /// **'Build Brand'**
  String get onboardingStatBuildBrand;

  /// No description provided for @roleChoosePath.
  ///
  /// In en, this message translates to:
  /// **'Choose Your Path'**
  String get roleChoosePath;

  /// No description provided for @roleQuestion.
  ///
  /// In en, this message translates to:
  /// **'How would you like to use FitLink?'**
  String get roleQuestion;

  /// No description provided for @roleClientTitle.
  ///
  /// In en, this message translates to:
  /// **'I am a Client'**
  String get roleClientTitle;

  /// No description provided for @roleClientSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Find a coach and start training.'**
  String get roleClientSubtitle;

  /// No description provided for @roleCoachTitle.
  ///
  /// In en, this message translates to:
  /// **'I am a Coach'**
  String get roleCoachTitle;

  /// No description provided for @roleCoachSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Manage clients and grow your business.'**
  String get roleCoachSubtitle;

  /// No description provided for @roleContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get roleContinue;

  /// No description provided for @authAlreadyHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account? '**
  String get authAlreadyHaveAccount;

  /// No description provided for @authLogin.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get authLogin;

  /// No description provided for @shareProfileLink.
  ///
  /// In en, this message translates to:
  /// **'Share my profile link'**
  String get shareProfileLink;

  /// No description provided for @shareProfileSubject.
  ///
  /// In en, this message translates to:
  /// **'My FitLink profile'**
  String get shareProfileSubject;

  /// Share text for the coach public profile link.
  ///
  /// In en, this message translates to:
  /// **'Train with me on FitLink: {url}'**
  String shareProfileMessage(String url);

  /// No description provided for @shareLinkCopied.
  ///
  /// In en, this message translates to:
  /// **'Link copied'**
  String get shareLinkCopied;

  /// No description provided for @shareLinkUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Your public link is not ready yet.'**
  String get shareLinkUnavailable;

  /// No description provided for @currencyEgp.
  ///
  /// In en, this message translates to:
  /// **'EGP'**
  String get currencyEgp;

  /// No description provided for @languageToggleLabel.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageToggleLabel;

  /// No description provided for @authWelcomeBack.
  ///
  /// In en, this message translates to:
  /// **'Welcome Back'**
  String get authWelcomeBack;

  /// No description provided for @authSignInSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in to continue your journey.'**
  String get authSignInSubtitle;

  /// No description provided for @authPhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Phone Number'**
  String get authPhoneNumber;

  /// No description provided for @authPassword.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get authPassword;

  /// No description provided for @authForgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot Password?'**
  String get authForgotPassword;

  /// No description provided for @authPasswordRecoveryUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Password recovery is not available yet. Contact support if you need help signing in.'**
  String get authPasswordRecoveryUnavailable;

  /// No description provided for @authSignIn.
  ///
  /// In en, this message translates to:
  /// **'Sign In'**
  String get authSignIn;

  /// No description provided for @authNoAccount.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account? '**
  String get authNoAccount;

  /// No description provided for @authRegister.
  ///
  /// In en, this message translates to:
  /// **'Register'**
  String get authRegister;

  /// No description provided for @authEnterCredentials.
  ///
  /// In en, this message translates to:
  /// **'Please enter your phone number and password.'**
  String get authEnterCredentials;

  /// No description provided for @homeBrowseBySpecialty.
  ///
  /// In en, this message translates to:
  /// **'Browse by Specialty'**
  String get homeBrowseBySpecialty;

  /// No description provided for @homeSeeAll.
  ///
  /// In en, this message translates to:
  /// **'See All'**
  String get homeSeeAll;

  /// No description provided for @homeFeaturedCoaches.
  ///
  /// In en, this message translates to:
  /// **'Featured Coaches'**
  String get homeFeaturedCoaches;

  /// No description provided for @homeTopRated.
  ///
  /// In en, this message translates to:
  /// **'Top Rated This Week'**
  String get homeTopRated;

  /// No description provided for @homeSpecialtiesUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Specialties are not available yet. Try again.'**
  String get homeSpecialtiesUnavailable;

  /// No description provided for @homeTodayDay.
  ///
  /// In en, this message translates to:
  /// **'Today · Day {day}'**
  String homeTodayDay(int day);

  /// No description provided for @homeMealsExercises.
  ///
  /// In en, this message translates to:
  /// **'{meals} meals · {exercises} exercises'**
  String homeMealsExercises(int meals, int exercises);

  /// No description provided for @homeGoodMorning.
  ///
  /// In en, this message translates to:
  /// **'Good morning,'**
  String get homeGoodMorning;

  /// No description provided for @authMale.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get authMale;

  /// No description provided for @authFemale.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get authFemale;

  /// No description provided for @authGoalLoseWeight.
  ///
  /// In en, this message translates to:
  /// **'Lose Weight'**
  String get authGoalLoseWeight;

  /// No description provided for @authGoalBuildMuscle.
  ///
  /// In en, this message translates to:
  /// **'Build Muscle'**
  String get authGoalBuildMuscle;

  /// No description provided for @authGoalStayFit.
  ///
  /// In en, this message translates to:
  /// **'Stay Fit'**
  String get authGoalStayFit;

  /// No description provided for @authGoalEndurance.
  ///
  /// In en, this message translates to:
  /// **'Endurance'**
  String get authGoalEndurance;

  /// No description provided for @authLevelBeginner.
  ///
  /// In en, this message translates to:
  /// **'Beginner'**
  String get authLevelBeginner;

  /// No description provided for @authLevelIntermediate.
  ///
  /// In en, this message translates to:
  /// **'Intermediate'**
  String get authLevelIntermediate;

  /// No description provided for @authLevelAdvanced.
  ///
  /// In en, this message translates to:
  /// **'Advanced'**
  String get authLevelAdvanced;

  /// No description provided for @authCreateAccount.
  ///
  /// In en, this message translates to:
  /// **'Create Account'**
  String get authCreateAccount;

  /// No description provided for @authCreateAccountSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Join the premier fitness community.'**
  String get authCreateAccountSubtitle;

  /// No description provided for @authFullName.
  ///
  /// In en, this message translates to:
  /// **'Full Name'**
  String get authFullName;

  /// No description provided for @authNameHint.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get authNameHint;

  /// No description provided for @authEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get authEmail;

  /// No description provided for @authConfirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get authConfirmPassword;

  /// No description provided for @authGender.
  ///
  /// In en, this message translates to:
  /// **'Gender'**
  String get authGender;

  /// No description provided for @authSelectGender.
  ///
  /// In en, this message translates to:
  /// **'Select gender'**
  String get authSelectGender;

  /// No description provided for @authDateOfBirth.
  ///
  /// In en, this message translates to:
  /// **'Date of Birth'**
  String get authDateOfBirth;

  /// No description provided for @authHeightCm.
  ///
  /// In en, this message translates to:
  /// **'Height (cm)'**
  String get authHeightCm;

  /// No description provided for @authWeightKg.
  ///
  /// In en, this message translates to:
  /// **'Weight (kg)'**
  String get authWeightKg;

  /// No description provided for @authGoal.
  ///
  /// In en, this message translates to:
  /// **'Goal'**
  String get authGoal;

  /// No description provided for @authSelectGoal.
  ///
  /// In en, this message translates to:
  /// **'Select your goal'**
  String get authSelectGoal;

  /// No description provided for @authExperienceLevel.
  ///
  /// In en, this message translates to:
  /// **'Experience Level'**
  String get authExperienceLevel;

  /// No description provided for @authSelectExperience.
  ///
  /// In en, this message translates to:
  /// **'Select experience'**
  String get authSelectExperience;

  /// No description provided for @authRegisterButton.
  ///
  /// In en, this message translates to:
  /// **'Register'**
  String get authRegisterButton;

  /// No description provided for @authFillRequired.
  ///
  /// In en, this message translates to:
  /// **'Please fill in all required fields.'**
  String get authFillRequired;

  /// No description provided for @authPasswordsMismatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match.'**
  String get authPasswordsMismatch;

  /// No description provided for @authAgreeTerms.
  ///
  /// In en, this message translates to:
  /// **'Please agree to the Terms & Conditions.'**
  String get authAgreeTerms;

  /// No description provided for @authTermsAgreePrefix.
  ///
  /// In en, this message translates to:
  /// **'I agree to the '**
  String get authTermsAgreePrefix;

  /// No description provided for @authTermsAndConditions.
  ///
  /// In en, this message translates to:
  /// **'Terms & Conditions'**
  String get authTermsAndConditions;

  /// No description provided for @authAnd.
  ///
  /// In en, this message translates to:
  /// **' and '**
  String get authAnd;

  /// No description provided for @authPrivacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get authPrivacyPolicy;

  /// No description provided for @authTermsSuffix.
  ///
  /// In en, this message translates to:
  /// **' of FitLink.'**
  String get authTermsSuffix;

  /// No description provided for @coachRegTitle.
  ///
  /// In en, this message translates to:
  /// **'Create Coach Account'**
  String get coachRegTitle;

  /// No description provided for @coachRegSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Submit your profile for admin approval.'**
  String get coachRegSubtitle;

  /// No description provided for @coachRegNameHint.
  ///
  /// In en, this message translates to:
  /// **'Your name'**
  String get coachRegNameHint;

  /// No description provided for @coachRegEmailLabel.
  ///
  /// In en, this message translates to:
  /// **'Email Address'**
  String get coachRegEmailLabel;

  /// No description provided for @coachRegBio.
  ///
  /// In en, this message translates to:
  /// **'Bio'**
  String get coachRegBio;

  /// No description provided for @coachRegBioHint.
  ///
  /// In en, this message translates to:
  /// **'Tell clients about your coaching'**
  String get coachRegBioHint;

  /// No description provided for @coachRegYears.
  ///
  /// In en, this message translates to:
  /// **'Years of Experience'**
  String get coachRegYears;

  /// No description provided for @coachRegMonthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly Subscription'**
  String get coachRegMonthly;

  /// No description provided for @coachRegSpecializations.
  ///
  /// In en, this message translates to:
  /// **'Specializations'**
  String get coachRegSpecializations;

  /// No description provided for @coachRegSpecializationsHint.
  ///
  /// In en, this message translates to:
  /// **'Select one or more areas you coach in.'**
  String get coachRegSpecializationsHint;

  /// No description provided for @coachRegSpecializationsError.
  ///
  /// In en, this message translates to:
  /// **'Could not load specializations. Tap to retry.'**
  String get coachRegSpecializationsError;

  /// No description provided for @coachRegOnline.
  ///
  /// In en, this message translates to:
  /// **'Available online'**
  String get coachRegOnline;

  /// No description provided for @coachRegInPerson.
  ///
  /// In en, this message translates to:
  /// **'Available in person'**
  String get coachRegInPerson;

  /// No description provided for @coachRegCertificate.
  ///
  /// In en, this message translates to:
  /// **'Certificate'**
  String get coachRegCertificate;

  /// No description provided for @coachRegCertTitle.
  ///
  /// In en, this message translates to:
  /// **'Certificate Title'**
  String get coachRegCertTitle;

  /// No description provided for @coachRegCertTitleHint.
  ///
  /// In en, this message translates to:
  /// **'Certified Personal Trainer'**
  String get coachRegCertTitleHint;

  /// No description provided for @coachRegIssuer.
  ///
  /// In en, this message translates to:
  /// **'Issuer'**
  String get coachRegIssuer;

  /// No description provided for @coachRegUploadImage.
  ///
  /// In en, this message translates to:
  /// **'Upload image'**
  String get coachRegUploadImage;

  /// No description provided for @coachRegMissingFields.
  ///
  /// In en, this message translates to:
  /// **'Please fill in name, phone, password, and a certificate with an image.'**
  String get coachRegMissingFields;

  /// No description provided for @coachRegPickSpecialization.
  ///
  /// In en, this message translates to:
  /// **'Please select at least one specialization.'**
  String get coachRegPickSpecialization;

  /// No description provided for @coachRegPriceRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter a monthly subscription price.'**
  String get coachRegPriceRequired;

  /// No description provided for @coachRegSubmitted.
  ///
  /// In en, this message translates to:
  /// **'Registration submitted. Your account is pending admin approval.'**
  String get coachRegSubmitted;

  /// No description provided for @plansTitle.
  ///
  /// In en, this message translates to:
  /// **'Plans & subscriptions'**
  String get plansTitle;

  /// No description provided for @plansEmpty.
  ///
  /// In en, this message translates to:
  /// **'You have no subscriptions or plans yet. Subscribe from a coach profile.'**
  String get plansEmpty;

  /// No description provided for @plansSubscriptions.
  ///
  /// In en, this message translates to:
  /// **'Subscriptions'**
  String get plansSubscriptions;

  /// No description provided for @plansSubscriptionsHint.
  ///
  /// In en, this message translates to:
  /// **'Monthly coaching and ready-made plans you requested from coaches.'**
  String get plansSubscriptionsHint;

  /// No description provided for @plansNoSubscriptions.
  ///
  /// In en, this message translates to:
  /// **'No subscriptions yet.'**
  String get plansNoSubscriptions;

  /// No description provided for @plansActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get plansActive;

  /// No description provided for @commonMessage.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get commonMessage;

  /// No description provided for @commonCoach.
  ///
  /// In en, this message translates to:
  /// **'Coach'**
  String get commonCoach;

  /// No description provided for @plansPendingReview.
  ///
  /// In en, this message translates to:
  /// **'Pending coach review'**
  String get plansPendingReview;

  /// No description provided for @plansPastRequests.
  ///
  /// In en, this message translates to:
  /// **'Past requests'**
  String get plansPastRequests;

  /// No description provided for @plansAssigned.
  ///
  /// In en, this message translates to:
  /// **'Assigned plans'**
  String get plansAssigned;

  /// No description provided for @plansNoAssignments.
  ///
  /// In en, this message translates to:
  /// **'No active plan assignments.'**
  String get plansNoAssignments;

  /// No description provided for @commonPlan.
  ///
  /// In en, this message translates to:
  /// **'Plan'**
  String get commonPlan;

  /// No description provided for @plansStatusDay.
  ///
  /// In en, this message translates to:
  /// **'Status: {status} · Day {day}'**
  String plansStatusDay(Object status, Object day);

  /// No description provided for @plansRequests.
  ///
  /// In en, this message translates to:
  /// **'Plan requests'**
  String get plansRequests;

  /// No description provided for @plansNoRequests.
  ///
  /// In en, this message translates to:
  /// **'No pending plan requests.'**
  String get plansNoRequests;

  /// No description provided for @plansPlanRequest.
  ///
  /// In en, this message translates to:
  /// **'Plan request'**
  String get plansPlanRequest;

  /// No description provided for @plansDetails.
  ///
  /// In en, this message translates to:
  /// **'Plan details'**
  String get plansDetails;

  /// No description provided for @plansSummaryOnly.
  ///
  /// In en, this message translates to:
  /// **'Summary only until the coach accepts.'**
  String get plansSummaryOnly;

  /// No description provided for @commonDay.
  ///
  /// In en, this message translates to:
  /// **'Day {day}'**
  String commonDay(Object day);

  /// No description provided for @plansMeals.
  ///
  /// In en, this message translates to:
  /// **'Meals'**
  String get plansMeals;

  /// No description provided for @plansDayMeal.
  ///
  /// In en, this message translates to:
  /// **'Day {day} · {type}'**
  String plansDayMeal(Object day, Object type);

  /// No description provided for @plansExercises.
  ///
  /// In en, this message translates to:
  /// **'Exercises'**
  String get plansExercises;

  /// No description provided for @plansDayExercise.
  ///
  /// In en, this message translates to:
  /// **'Day {day} · {sets}x{reps}'**
  String plansDayExercise(Object day, Object sets, Object reps);

  /// No description provided for @wsSubDetails.
  ///
  /// In en, this message translates to:
  /// **'Subscription details'**
  String get wsSubDetails;

  /// No description provided for @wsSubNotFound.
  ///
  /// In en, this message translates to:
  /// **'Subscription not found'**
  String get wsSubNotFound;

  /// No description provided for @wsSubType.
  ///
  /// In en, this message translates to:
  /// **'TYPE'**
  String get wsSubType;

  /// No description provided for @wsSubOffering.
  ///
  /// In en, this message translates to:
  /// **'OFFERING'**
  String get wsSubOffering;

  /// No description provided for @wsSubPrice.
  ///
  /// In en, this message translates to:
  /// **'PRICE'**
  String get wsSubPrice;

  /// No description provided for @wsSubClient.
  ///
  /// In en, this message translates to:
  /// **'CLIENT'**
  String get wsSubClient;

  /// No description provided for @wsSubStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get wsSubStatus;

  /// No description provided for @wsSubGoal.
  ///
  /// In en, this message translates to:
  /// **'Goal: {goal}'**
  String wsSubGoal(Object goal);

  /// No description provided for @wsSubMonthlyUntil.
  ///
  /// In en, this message translates to:
  /// **'Monthly coaching runs until {date}.'**
  String wsSubMonthlyUntil(Object date);

  /// No description provided for @wsSubPlanStatus.
  ///
  /// In en, this message translates to:
  /// **'This plan subscription is {status}.'**
  String wsSubPlanStatus(Object status);

  /// No description provided for @wsSubReadyMade.
  ///
  /// In en, this message translates to:
  /// **'Ready-made plan'**
  String get wsSubReadyMade;

  /// No description provided for @wsSubMonthlyCoaching.
  ///
  /// In en, this message translates to:
  /// **'Monthly online coaching'**
  String get wsSubMonthlyCoaching;

  /// No description provided for @wsSubOnlineCoachingPlan.
  ///
  /// In en, this message translates to:
  /// **'Online coaching plan'**
  String get wsSubOnlineCoachingPlan;

  /// No description provided for @wsSubAcceptMonthly.
  ///
  /// In en, this message translates to:
  /// **'Accept to start one month of online coaching at the saved price.'**
  String get wsSubAcceptMonthly;

  /// No description provided for @wsSubAcceptPlan.
  ///
  /// In en, this message translates to:
  /// **'Accept to assign this plan and unlock meals and exercises for the client.'**
  String get wsSubAcceptPlan;

  /// No description provided for @wsSubMessageClient.
  ///
  /// In en, this message translates to:
  /// **'Message client'**
  String get wsSubMessageClient;

  /// No description provided for @wsSubAcceptTitle.
  ///
  /// In en, this message translates to:
  /// **'Accept subscription?'**
  String get wsSubAcceptTitle;

  /// No description provided for @wsSubRejectTitle.
  ///
  /// In en, this message translates to:
  /// **'Reject subscription?'**
  String get wsSubRejectTitle;

  /// No description provided for @wsSubAcceptedFor.
  ///
  /// In en, this message translates to:
  /// **'Accepted for {name}'**
  String wsSubAcceptedFor(Object name);

  /// No description provided for @wsSubRejected.
  ///
  /// In en, this message translates to:
  /// **'Subscription rejected'**
  String get wsSubRejected;

  /// No description provided for @wsSubRejectWillNot.
  ///
  /// In en, this message translates to:
  /// **'{name} will not receive {title}.'**
  String wsSubRejectWillNot(Object name, Object title);

  /// No description provided for @wsSubAcceptPrompt.
  ///
  /// In en, this message translates to:
  /// **'Start one month of online coaching with {name} at {price}?'**
  String wsSubAcceptPrompt(Object name, Object price);

  /// No description provided for @commonAccept.
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get commonAccept;

  /// No description provided for @commonReject.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get commonReject;

  /// No description provided for @commonCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get commonCancel;

  /// No description provided for @wsSubTheEndDate.
  ///
  /// In en, this message translates to:
  /// **'the end date'**
  String get wsSubTheEndDate;

  /// No description provided for @wsSubClientFallback.
  ///
  /// In en, this message translates to:
  /// **'Client'**
  String get wsSubClientFallback;

  /// No description provided for @langEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get langEnglish;

  /// No description provided for @langArabic.
  ///
  /// In en, this message translates to:
  /// **'Arabic'**
  String get langArabic;

  /// No description provided for @commonMessages.
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get commonMessages;

  /// No description provided for @commonNotifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get commonNotifications;

  /// No description provided for @commonDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get commonDelete;

  /// No description provided for @commonSubmitting.
  ///
  /// In en, this message translates to:
  /// **'Submitting…'**
  String get commonSubmitting;

  /// No description provided for @statusPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get statusPending;

  /// No description provided for @statusRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get statusRejected;

  /// No description provided for @statusGetPlan.
  ///
  /// In en, this message translates to:
  /// **'Get plan'**
  String get statusGetPlan;

  /// No description provided for @profilePersonalInfo.
  ///
  /// In en, this message translates to:
  /// **'Personal Information'**
  String get profilePersonalInfo;

  /// No description provided for @profileLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get profileLanguage;

  /// No description provided for @profileLanguageHint.
  ///
  /// In en, this message translates to:
  /// **'Choose the language the app shows.'**
  String get profileLanguageHint;

  /// No description provided for @profileDeleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get profileDeleteAccount;

  /// No description provided for @profileDeleteAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete account?'**
  String get profileDeleteAccountTitle;

  /// No description provided for @profileDeleteAccountBody.
  ///
  /// In en, this message translates to:
  /// **'This permanently deletes your account. Enter your password to confirm.'**
  String get profileDeleteAccountBody;

  /// No description provided for @profileLogoutTitle.
  ///
  /// In en, this message translates to:
  /// **'Log out?'**
  String get profileLogoutTitle;

  /// No description provided for @profileLogoutClientBody.
  ///
  /// In en, this message translates to:
  /// **'You will need to sign in again to access your account.'**
  String get profileLogoutClientBody;

  /// No description provided for @profileLogoutCoachBody.
  ///
  /// In en, this message translates to:
  /// **'You will need to sign in again to access your coach workspace.'**
  String get profileLogoutCoachBody;

  /// No description provided for @profileLogout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get profileLogout;

  /// No description provided for @profileDeleteCoachTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete coach account?'**
  String get profileDeleteCoachTitle;

  /// No description provided for @profileDeleteCoachBody.
  ///
  /// In en, this message translates to:
  /// **'Account deletion will be wired to the API later.'**
  String get profileDeleteCoachBody;

  /// No description provided for @hubTitle.
  ///
  /// In en, this message translates to:
  /// **'Coach profile'**
  String get hubTitle;

  /// No description provided for @hubYearsSpecializations.
  ///
  /// In en, this message translates to:
  /// **'{years} years · {specializations}'**
  String hubYearsSpecializations(Object years, Object specializations);

  /// No description provided for @hubHourly.
  ///
  /// In en, this message translates to:
  /// **'Hourly'**
  String get hubHourly;

  /// No description provided for @hubMonthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get hubMonthly;

  /// No description provided for @hubOnline.
  ///
  /// In en, this message translates to:
  /// **'Online'**
  String get hubOnline;

  /// No description provided for @hubInPerson.
  ///
  /// In en, this message translates to:
  /// **'In person'**
  String get hubInPerson;

  /// No description provided for @hubCertificates.
  ///
  /// In en, this message translates to:
  /// **'Certificates'**
  String get hubCertificates;

  /// No description provided for @hubCertLine.
  ///
  /// In en, this message translates to:
  /// **'{title} · {issuer}'**
  String hubCertLine(Object title, Object issuer);

  /// No description provided for @hubEditPublicProfile.
  ///
  /// In en, this message translates to:
  /// **'Edit public profile'**
  String get hubEditPublicProfile;

  /// No description provided for @hubSpecializations.
  ///
  /// In en, this message translates to:
  /// **'Specializations & skills'**
  String get hubSpecializations;

  /// No description provided for @cpAbout.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get cpAbout;

  /// No description provided for @cpSpecializations.
  ///
  /// In en, this message translates to:
  /// **'Specializations'**
  String get cpSpecializations;

  /// No description provided for @cpExperience.
  ///
  /// In en, this message translates to:
  /// **'Experience'**
  String get cpExperience;

  /// No description provided for @cpCertifications.
  ///
  /// In en, this message translates to:
  /// **'Certifications'**
  String get cpCertifications;

  /// No description provided for @cpPlans.
  ///
  /// In en, this message translates to:
  /// **'Plans'**
  String get cpPlans;

  /// No description provided for @cpRateThisCoach.
  ///
  /// In en, this message translates to:
  /// **'Rate this coach'**
  String get cpRateThisCoach;

  /// No description provided for @cpPricing.
  ///
  /// In en, this message translates to:
  /// **'Pricing'**
  String get cpPricing;

  /// No description provided for @cpTransformations.
  ///
  /// In en, this message translates to:
  /// **'Transformations'**
  String get cpTransformations;

  /// No description provided for @cpAwaitingVerification.
  ///
  /// In en, this message translates to:
  /// **'This coach is awaiting identity verification.'**
  String get cpAwaitingVerification;

  /// No description provided for @cpRatingHint.
  ///
  /// In en, this message translates to:
  /// **'Tap the stars to choose a rating. The submit button will appear after you select one.'**
  String get cpRatingHint;

  /// No description provided for @cpSubmitRating.
  ///
  /// In en, this message translates to:
  /// **'Submit rating'**
  String get cpSubmitRating;

  /// No description provided for @cpYearsCoaching.
  ///
  /// In en, this message translates to:
  /// **'{years}+ years coaching'**
  String cpYearsCoaching(Object years);

  /// No description provided for @cpTitle.
  ///
  /// In en, this message translates to:
  /// **'Coach Profile'**
  String get cpTitle;

  /// No description provided for @cpFavoritesUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Favorites are not available in this API version.'**
  String get cpFavoritesUnavailable;

  /// No description provided for @cpSharingUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Sharing is not available yet.'**
  String get cpSharingUnavailable;

  /// No description provided for @cpBrowseReadyPlans.
  ///
  /// In en, this message translates to:
  /// **'Browse ready plans'**
  String get cpBrowseReadyPlans;

  /// No description provided for @cpOnlineCoaching.
  ///
  /// In en, this message translates to:
  /// **'Online coaching'**
  String get cpOnlineCoaching;

  /// No description provided for @cpSubscribe.
  ///
  /// In en, this message translates to:
  /// **'Subscribe'**
  String get cpSubscribe;

  /// No description provided for @cpReadyMadePlans.
  ///
  /// In en, this message translates to:
  /// **'Ready-made plans'**
  String get cpReadyMadePlans;

  /// No description provided for @commonViewAll.
  ///
  /// In en, this message translates to:
  /// **'View all'**
  String get commonViewAll;

  /// No description provided for @chSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Manage plans, subscription requests, and active clients.'**
  String get chSubtitle;

  /// No description provided for @chPendingRequests.
  ///
  /// In en, this message translates to:
  /// **'{count} pending {word}'**
  String chPendingRequests(Object count, Object word);

  /// No description provided for @chSubscriptionOne.
  ///
  /// In en, this message translates to:
  /// **'subscription'**
  String get chSubscriptionOne;

  /// No description provided for @chSubscriptionMany.
  ///
  /// In en, this message translates to:
  /// **'subscriptions'**
  String get chSubscriptionMany;

  /// No description provided for @chEarningsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Monthly coaching and plan purchases'**
  String get chEarningsSubtitle;

  /// No description provided for @chActivePlans.
  ///
  /// In en, this message translates to:
  /// **'Active plans'**
  String get chActivePlans;

  /// No description provided for @chPendingSubscriptions.
  ///
  /// In en, this message translates to:
  /// **'Pending subscriptions'**
  String get chPendingSubscriptions;

  /// No description provided for @chActiveClients.
  ///
  /// In en, this message translates to:
  /// **'Active clients'**
  String get chActiveClients;

  /// No description provided for @chQuickActions.
  ///
  /// In en, this message translates to:
  /// **'Quick actions'**
  String get chQuickActions;

  /// No description provided for @chCreatePlan.
  ///
  /// In en, this message translates to:
  /// **'Create plan'**
  String get chCreatePlan;

  /// No description provided for @chRequests.
  ///
  /// In en, this message translates to:
  /// **'Requests'**
  String get chRequests;

  /// No description provided for @chClients.
  ///
  /// In en, this message translates to:
  /// **'Clients'**
  String get chClients;

  /// No description provided for @chEditProfile.
  ///
  /// In en, this message translates to:
  /// **'Edit profile'**
  String get chEditProfile;

  /// No description provided for @chLatestRequests.
  ///
  /// In en, this message translates to:
  /// **'Latest requests'**
  String get chLatestRequests;

  /// No description provided for @chNoPendingRequests.
  ///
  /// In en, this message translates to:
  /// **'No pending requests. Published plans will appear here when clients request them.'**
  String get chNoPendingRequests;

  /// No description provided for @chHelloCoach.
  ///
  /// In en, this message translates to:
  /// **'Hello, Coach {name}'**
  String chHelloCoach(Object name);

  /// No description provided for @chNotificationsUnread.
  ///
  /// In en, this message translates to:
  /// **'Notifications, {count} unread'**
  String chNotificationsUnread(Object count);

  /// No description provided for @crNotFound.
  ///
  /// In en, this message translates to:
  /// **'Request not found'**
  String get crNotFound;

  /// No description provided for @crDetails.
  ///
  /// In en, this message translates to:
  /// **'Request details'**
  String get crDetails;

  /// No description provided for @crPlanLabel.
  ///
  /// In en, this message translates to:
  /// **'PLAN'**
  String get crPlanLabel;

  /// No description provided for @crTheBrief.
  ///
  /// In en, this message translates to:
  /// **'The brief'**
  String get crTheBrief;

  /// No description provided for @crAcceptHint.
  ///
  /// In en, this message translates to:
  /// **'The client requested this plan. Accept to assign it and unlock full details for them.'**
  String get crAcceptHint;

  /// No description provided for @crAcceptTitle.
  ///
  /// In en, this message translates to:
  /// **'Accept this request?'**
  String get crAcceptTitle;

  /// No description provided for @crAssignedTo.
  ///
  /// In en, this message translates to:
  /// **'Assigned to {name}'**
  String crAssignedTo(Object name);

  /// No description provided for @crRejectTitle.
  ///
  /// In en, this message translates to:
  /// **'Reject this request?'**
  String get crRejectTitle;

  /// No description provided for @crRejected.
  ///
  /// In en, this message translates to:
  /// **'Request rejected'**
  String get crRejected;

  /// No description provided for @commonAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get commonAdd;

  /// No description provided for @commonName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get commonName;

  /// No description provided for @commonEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get commonEmail;

  /// No description provided for @commonBio.
  ///
  /// In en, this message translates to:
  /// **'Bio'**
  String get commonBio;

  /// No description provided for @pdNotFound.
  ///
  /// In en, this message translates to:
  /// **'Plan not found'**
  String get pdNotFound;

  /// No description provided for @pdEditPlan.
  ///
  /// In en, this message translates to:
  /// **'Edit plan'**
  String get pdEditPlan;

  /// No description provided for @pdNoDescription.
  ///
  /// In en, this message translates to:
  /// **'No description yet.'**
  String get pdNoDescription;

  /// No description provided for @pdDays.
  ///
  /// In en, this message translates to:
  /// **'{days} days'**
  String pdDays(Object days);

  /// No description provided for @pdNoExercises.
  ///
  /// In en, this message translates to:
  /// **'No exercises yet. Add day, sets, reps, muscle group, and equipment.'**
  String get pdNoExercises;

  /// No description provided for @pdExerciseLine.
  ///
  /// In en, this message translates to:
  /// **'Day {day} · {name}'**
  String pdExerciseLine(Object day, Object name);

  /// No description provided for @pdNoMeals.
  ///
  /// In en, this message translates to:
  /// **'No meals yet. Add a day number, name, and meal type.'**
  String get pdNoMeals;

  /// No description provided for @pdMealLine.
  ///
  /// In en, this message translates to:
  /// **'Day {day} · {type}'**
  String pdMealLine(Object day, Object type);

  /// No description provided for @pdMacros.
  ///
  /// In en, this message translates to:
  /// **'{calories} kcal · P{protein} C{carbs} F{fat}'**
  String pdMacros(Object calories, Object protein, Object carbs, Object fat);

  /// No description provided for @pdNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get pdNotes;

  /// No description provided for @pdDeletePlan.
  ///
  /// In en, this message translates to:
  /// **'Delete plan'**
  String get pdDeletePlan;

  /// No description provided for @pdDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete {title}?'**
  String pdDeleteTitle(Object title);

  /// No description provided for @pdDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'This removes the plan and its meals and exercises from this workspace.'**
  String get pdDeleteBody;

  /// No description provided for @pdAddMeal.
  ///
  /// In en, this message translates to:
  /// **'Add meal'**
  String get pdAddMeal;

  /// No description provided for @pdDayNumber.
  ///
  /// In en, this message translates to:
  /// **'Day number'**
  String get pdDayNumber;

  /// No description provided for @pdSaveMeal.
  ///
  /// In en, this message translates to:
  /// **'Save meal'**
  String get pdSaveMeal;

  /// No description provided for @pdAddExercise.
  ///
  /// In en, this message translates to:
  /// **'Add exercise'**
  String get pdAddExercise;

  /// No description provided for @pdSaveExercise.
  ///
  /// In en, this message translates to:
  /// **'Save exercise'**
  String get pdSaveExercise;

  /// No description provided for @epTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit coach profile'**
  String get epTitle;

  /// No description provided for @epSubtitle.
  ///
  /// In en, this message translates to:
  /// **'These fields match the coach profile API. Photo and intro video will upload later.'**
  String get epSubtitle;

  /// No description provided for @epFullName.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get epFullName;

  /// No description provided for @epPhone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get epPhone;

  /// No description provided for @epYears.
  ///
  /// In en, this message translates to:
  /// **'Years of experience'**
  String get epYears;

  /// No description provided for @epHourlyPrice.
  ///
  /// In en, this message translates to:
  /// **'Hourly price'**
  String get epHourlyPrice;

  /// No description provided for @epMonthlyPrice.
  ///
  /// In en, this message translates to:
  /// **'Monthly subscription price'**
  String get epMonthlyPrice;

  /// No description provided for @epAvailability.
  ///
  /// In en, this message translates to:
  /// **'Availability days'**
  String get epAvailability;

  /// No description provided for @epSkills.
  ///
  /// In en, this message translates to:
  /// **'Skills (comma separated)'**
  String get epSkills;

  /// No description provided for @epSaveProfile.
  ///
  /// In en, this message translates to:
  /// **'Save profile'**
  String get epSaveProfile;

  /// No description provided for @peTitlePriceRequired.
  ///
  /// In en, this message translates to:
  /// **'Title and price are required.'**
  String get peTitlePriceRequired;

  /// No description provided for @peCreatePlan.
  ///
  /// In en, this message translates to:
  /// **'Create plan'**
  String get peCreatePlan;

  /// No description provided for @peTitle.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get peTitle;

  /// No description provided for @peTitleHint.
  ///
  /// In en, this message translates to:
  /// **'4-week fat loss'**
  String get peTitleHint;

  /// No description provided for @pePrice.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get pePrice;

  /// No description provided for @peDescription.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get peDescription;

  /// No description provided for @peDescriptionHint.
  ///
  /// In en, this message translates to:
  /// **'What this plan includes'**
  String get peDescriptionHint;

  /// No description provided for @peGoal.
  ///
  /// In en, this message translates to:
  /// **'Goal'**
  String get peGoal;

  /// No description provided for @peGoalHint.
  ///
  /// In en, this message translates to:
  /// **'Lose weight'**
  String get peGoalHint;

  /// No description provided for @peDuration.
  ///
  /// In en, this message translates to:
  /// **'Duration (days)'**
  String get peDuration;

  /// No description provided for @peLevel.
  ///
  /// In en, this message translates to:
  /// **'Experience level'**
  String get peLevel;

  /// No description provided for @peLevelHint.
  ///
  /// In en, this message translates to:
  /// **'Beginner'**
  String get peLevelHint;

  /// No description provided for @peNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get peNotes;

  /// No description provided for @peNotesHint.
  ///
  /// In en, this message translates to:
  /// **'Internal coaching notes'**
  String get peNotesHint;

  /// No description provided for @peStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get peStatus;

  /// No description provided for @peSave.
  ///
  /// In en, this message translates to:
  /// **'Save plan'**
  String get peSave;

  /// No description provided for @ntUnreadUpdates.
  ///
  /// In en, this message translates to:
  /// **'{count} unread updates'**
  String ntUnreadUpdates(Object count);

  /// No description provided for @ntSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Booking, message, and payment updates'**
  String get ntSubtitle;

  /// No description provided for @ntFindCoach.
  ///
  /// In en, this message translates to:
  /// **'Find a coach'**
  String get ntFindCoach;

  /// No description provided for @ntToday.
  ///
  /// In en, this message translates to:
  /// **'TODAY'**
  String get ntToday;

  /// No description provided for @ntEarlier.
  ///
  /// In en, this message translates to:
  /// **'EARLIER'**
  String get ntEarlier;

  /// No description provided for @ntEmptyAll.
  ///
  /// In en, this message translates to:
  /// **'When a coach replies, confirms a session, or a payment lands, it will show up here.'**
  String get ntEmptyAll;

  /// No description provided for @ntEmptyMessages.
  ///
  /// In en, this message translates to:
  /// **'No message alerts right now. Replies from coaches will land in this filter.'**
  String get ntEmptyMessages;

  /// No description provided for @commonBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get commonBack;

  /// No description provided for @ntMarkAllRead.
  ///
  /// In en, this message translates to:
  /// **'Mark all read'**
  String get ntMarkAllRead;

  /// No description provided for @ntMarkAsRead.
  ///
  /// In en, this message translates to:
  /// **'Mark as read'**
  String get ntMarkAsRead;

  /// No description provided for @profileEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Profile'**
  String get profileEditTitle;

  /// No description provided for @profileEditSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Update your photo and personal details.'**
  String get profileEditSubtitle;

  /// No description provided for @profileLocation.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get profileLocation;

  /// No description provided for @profileSaveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save Changes'**
  String get profileSaveChanges;

  /// No description provided for @profilePhotoLater.
  ///
  /// In en, this message translates to:
  /// **'Photo upload will be available in a later update.'**
  String get profilePhotoLater;

  /// No description provided for @ntNew.
  ///
  /// In en, this message translates to:
  /// **'NEW'**
  String get ntNew;

  /// No description provided for @ntRead.
  ///
  /// In en, this message translates to:
  /// **'Read'**
  String get ntRead;

  /// No description provided for @ntUnread.
  ///
  /// In en, this message translates to:
  /// **'Unread'**
  String get ntUnread;

  /// No description provided for @ntBookingTag.
  ///
  /// In en, this message translates to:
  /// **'BOOKING'**
  String get ntBookingTag;

  /// No description provided for @ntMessagesTag.
  ///
  /// In en, this message translates to:
  /// **'MESSAGES'**
  String get ntMessagesTag;

  /// No description provided for @ntPaymentTag.
  ///
  /// In en, this message translates to:
  /// **'PAYMENT'**
  String get ntPaymentTag;

  /// No description provided for @ntFitlinkTag.
  ///
  /// In en, this message translates to:
  /// **'FITLINK'**
  String get ntFitlinkTag;

  /// No description provided for @ntJustNow.
  ///
  /// In en, this message translates to:
  /// **'Just now'**
  String get ntJustNow;

  /// No description provided for @ntMinutesAgo.
  ///
  /// In en, this message translates to:
  /// **'{count}m ago'**
  String ntMinutesAgo(Object count);

  /// No description provided for @ntHoursAgo.
  ///
  /// In en, this message translates to:
  /// **'{count}h ago'**
  String ntHoursAgo(Object count);

  /// No description provided for @ntYesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get ntYesterday;

  /// No description provided for @ntDaysAgo.
  ///
  /// In en, this message translates to:
  /// **'{count}d ago'**
  String ntDaysAgo(Object count);

  /// Notifications bell screen
  ///
  /// In en, this message translates to:
  /// **'Reminders'**
  String get nfcReminders;

  /// Notifications bell screen
  ///
  /// In en, this message translates to:
  /// **'Announcements'**
  String get nfcAnnouncements;

  /// Notifications bell screen
  ///
  /// In en, this message translates to:
  /// **'REMINDER'**
  String get ntReminderTag;

  /// Notifications bell screen
  ///
  /// In en, this message translates to:
  /// **'No reminders right now. The daily workout reminder will land here.'**
  String get ntEmptyReminders;

  /// Notifications bell screen
  ///
  /// In en, this message translates to:
  /// **'No announcements from FitLink right now.'**
  String get ntEmptyAnnouncements;

  /// No description provided for @mtBreakfast.
  ///
  /// In en, this message translates to:
  /// **'Breakfast'**
  String get mtBreakfast;

  /// No description provided for @mtLunch.
  ///
  /// In en, this message translates to:
  /// **'Lunch'**
  String get mtLunch;

  /// No description provided for @mtDinner.
  ///
  /// In en, this message translates to:
  /// **'Dinner'**
  String get mtDinner;

  /// No description provided for @mtSnack.
  ///
  /// In en, this message translates to:
  /// **'Snack'**
  String get mtSnack;

  /// No description provided for @mtPreWorkout.
  ///
  /// In en, this message translates to:
  /// **'Pre-workout'**
  String get mtPreWorkout;

  /// No description provided for @mtPostWorkout.
  ///
  /// In en, this message translates to:
  /// **'Post-workout'**
  String get mtPostWorkout;

  /// No description provided for @mgChest.
  ///
  /// In en, this message translates to:
  /// **'Chest'**
  String get mgChest;

  /// No description provided for @mgBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get mgBack;

  /// No description provided for @mgLegs.
  ///
  /// In en, this message translates to:
  /// **'Legs'**
  String get mgLegs;

  /// No description provided for @mgShoulders.
  ///
  /// In en, this message translates to:
  /// **'Shoulders'**
  String get mgShoulders;

  /// No description provided for @mgArms.
  ///
  /// In en, this message translates to:
  /// **'Arms'**
  String get mgArms;

  /// No description provided for @mgCore.
  ///
  /// In en, this message translates to:
  /// **'Core'**
  String get mgCore;

  /// No description provided for @mgFullBody.
  ///
  /// In en, this message translates to:
  /// **'Full body'**
  String get mgFullBody;

  /// No description provided for @eqBodyweight.
  ///
  /// In en, this message translates to:
  /// **'Bodyweight'**
  String get eqBodyweight;

  /// No description provided for @eqDumbbell.
  ///
  /// In en, this message translates to:
  /// **'Dumbbell'**
  String get eqDumbbell;

  /// No description provided for @eqBar.
  ///
  /// In en, this message translates to:
  /// **'Bar'**
  String get eqBar;

  /// No description provided for @eqMachine.
  ///
  /// In en, this message translates to:
  /// **'Machine'**
  String get eqMachine;

  /// No description provided for @eqNone.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get eqNone;

  /// No description provided for @psDraft.
  ///
  /// In en, this message translates to:
  /// **'Draft'**
  String get psDraft;

  /// No description provided for @psArchived.
  ///
  /// In en, this message translates to:
  /// **'Archived'**
  String get psArchived;

  /// No description provided for @filterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get filterAll;

  /// No description provided for @pdExerciseMeta.
  ///
  /// In en, this message translates to:
  /// **'{sets}×{reps} · {rest}s rest · {muscle} · {equipment}'**
  String pdExerciseMeta(
    Object sets,
    Object reps,
    Object rest,
    Object muscle,
    Object equipment,
  );

  /// No description provided for @ccSubtitle.
  ///
  /// In en, this message translates to:
  /// **'People currently assigned to one of your plans.'**
  String get ccSubtitle;

  /// No description provided for @ccSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search clients by name or goal...'**
  String get ccSearchHint;

  /// No description provided for @ccShowingResults.
  ///
  /// In en, this message translates to:
  /// **'Showing results for “{query}”'**
  String ccShowingResults(Object query);

  /// No description provided for @ccNoClients.
  ///
  /// In en, this message translates to:
  /// **'No assigned clients'**
  String get ccNoClients;

  /// No description provided for @ccNoClientsBody.
  ///
  /// In en, this message translates to:
  /// **'Accept a plan request to assign a client. You can also assign a plan later from the API.'**
  String get ccNoClientsBody;

  /// No description provided for @ccSearchTitle.
  ///
  /// In en, this message translates to:
  /// **'Search clients'**
  String get ccSearchTitle;

  /// No description provided for @ccSearchFieldHint.
  ///
  /// In en, this message translates to:
  /// **'Name, goal, or plan'**
  String get ccSearchFieldHint;

  /// No description provided for @ccSearch.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get ccSearch;

  /// No description provided for @crqNoPending.
  ///
  /// In en, this message translates to:
  /// **'No pending requests'**
  String get crqNoPending;

  /// No description provided for @crqNoActive.
  ///
  /// In en, this message translates to:
  /// **'No active subscriptions'**
  String get crqNoActive;

  /// No description provided for @crqNoSubs.
  ///
  /// In en, this message translates to:
  /// **'No subscriptions'**
  String get crqNoSubs;

  /// No description provided for @crqNewHere.
  ///
  /// In en, this message translates to:
  /// **'New requests will show here.'**
  String get crqNewHere;

  /// No description provided for @crqAcceptedHere.
  ///
  /// In en, this message translates to:
  /// **'Accepted subscriptions will show here.'**
  String get crqAcceptedHere;

  /// No description provided for @crqHistoryHere.
  ///
  /// In en, this message translates to:
  /// **'Subscription history will show here.'**
  String get crqHistoryHere;

  /// No description provided for @cpwNoCerts.
  ///
  /// In en, this message translates to:
  /// **'No certifications added yet.'**
  String get cpwNoCerts;

  /// No description provided for @cpwCertLine.
  ///
  /// In en, this message translates to:
  /// **'{issuer} · {year}'**
  String cpwCertLine(Object issuer, Object year);

  /// No description provided for @cpwGallerySoon.
  ///
  /// In en, this message translates to:
  /// **'Transformation gallery coming soon.'**
  String get cpwGallerySoon;

  /// No description provided for @cpwBefore.
  ///
  /// In en, this message translates to:
  /// **'Before'**
  String get cpwBefore;

  /// No description provided for @cpwAfter.
  ///
  /// In en, this message translates to:
  /// **'After'**
  String get cpwAfter;

  /// No description provided for @cpwMonthlyPlan.
  ///
  /// In en, this message translates to:
  /// **'Monthly coaching plan'**
  String get cpwMonthlyPlan;

  /// No description provided for @cpwMonthlyPlanBody.
  ///
  /// In en, this message translates to:
  /// **'Includes programming, check-ins & chat support'**
  String get cpwMonthlyPlanBody;

  /// No description provided for @cpwReviews.
  ///
  /// In en, this message translates to:
  /// **'{count} reviews'**
  String cpwReviews(Object count);

  /// No description provided for @cpwYears.
  ///
  /// In en, this message translates to:
  /// **'Years'**
  String get cpwYears;

  /// No description provided for @mccReviews.
  ///
  /// In en, this message translates to:
  /// **'({count} reviews)'**
  String mccReviews(Object count);

  /// No description provided for @mccViewProfileOf.
  ///
  /// In en, this message translates to:
  /// **'View {name} profile'**
  String mccViewProfileOf(Object name);

  /// No description provided for @mccViewProfile.
  ///
  /// In en, this message translates to:
  /// **'View Profile'**
  String get mccViewProfile;

  /// No description provided for @mccScheduleWith.
  ///
  /// In en, this message translates to:
  /// **'Schedule with {name}'**
  String mccScheduleWith(Object name);

  /// No description provided for @mccVerified.
  ///
  /// In en, this message translates to:
  /// **'Verified'**
  String get mccVerified;

  /// No description provided for @mccTopRated.
  ///
  /// In en, this message translates to:
  /// **'Top Rated'**
  String get mccTopRated;

  /// No description provided for @mccRemoveSaved.
  ///
  /// In en, this message translates to:
  /// **'Remove {name} from saved'**
  String mccRemoveSaved(Object name);

  /// No description provided for @mccSave.
  ///
  /// In en, this message translates to:
  /// **'Save {name}'**
  String mccSave(Object name);

  /// No description provided for @trsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Based on client reviews this week'**
  String get trsSubtitle;

  /// No description provided for @trsTopPick.
  ///
  /// In en, this message translates to:
  /// **'Top Pick'**
  String get trsTopPick;

  /// No description provided for @trsViewCoach.
  ///
  /// In en, this message translates to:
  /// **'View Coach'**
  String get trsViewCoach;

  /// No description provided for @srCoachesFound.
  ///
  /// In en, this message translates to:
  /// **'{count} Coaches Found'**
  String srCoachesFound(Object count);

  /// No description provided for @srSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Top-tier experts matching your fitness goals and schedule.'**
  String get srSubtitle;

  /// No description provided for @srEmpty.
  ///
  /// In en, this message translates to:
  /// **'No coaches match this search yet.'**
  String get srEmpty;

  /// No description provided for @srLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading…'**
  String get srLoading;

  /// No description provided for @srLoadMore.
  ///
  /// In en, this message translates to:
  /// **'Load More Results'**
  String get srLoadMore;

  /// No description provided for @srSpecialtiesUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Specialties are not available yet. Try again.'**
  String get srSpecialtiesUnavailable;

  /// No description provided for @chatLivePaused.
  ///
  /// In en, this message translates to:
  /// **'Live updates paused. New messages still send.'**
  String get chatLivePaused;

  /// No description provided for @chatSayHello.
  ///
  /// In en, this message translates to:
  /// **'Say hello to {name}'**
  String chatSayHello(Object name);

  /// No description provided for @chatPhotoTooLarge.
  ///
  /// In en, this message translates to:
  /// **'Photos must be 5 MB or smaller'**
  String get chatPhotoTooLarge;

  /// No description provided for @chatPhoto.
  ///
  /// In en, this message translates to:
  /// **'Photo'**
  String get chatPhoto;

  /// No description provided for @chatSeen.
  ///
  /// In en, this message translates to:
  /// **'{time} · Seen'**
  String chatSeen(Object time);

  /// No description provided for @chatSendPhoto.
  ///
  /// In en, this message translates to:
  /// **'Send a photo'**
  String get chatSendPhoto;

  /// No description provided for @chatMessageHint.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get chatMessageHint;

  /// No description provided for @chatSend.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get chatSend;

  /// No description provided for @convEmpty.
  ///
  /// In en, this message translates to:
  /// **'No chats yet. Messaging opens after a coach accepts your subscription.'**
  String get convEmpty;

  /// No description provided for @convNoMessages.
  ///
  /// In en, this message translates to:
  /// **'No messages yet'**
  String get convNoMessages;

  /// No description provided for @convChat.
  ///
  /// In en, this message translates to:
  /// **'Chat'**
  String get convChat;

  /// No description provided for @convUnpin.
  ///
  /// In en, this message translates to:
  /// **'Unpin'**
  String get convUnpin;

  /// No description provided for @convPin.
  ///
  /// In en, this message translates to:
  /// **'Pin'**
  String get convPin;

  /// No description provided for @chatErrLoadAccount.
  ///
  /// In en, this message translates to:
  /// **'Could not load your account'**
  String get chatErrLoadAccount;

  /// No description provided for @chatErrOpenChat.
  ///
  /// In en, this message translates to:
  /// **'Could not open chat'**
  String get chatErrOpenChat;

  /// No description provided for @chatErrTooLong.
  ///
  /// In en, this message translates to:
  /// **'Message must be 5000 characters or less'**
  String get chatErrTooLong;

  /// No description provided for @chatErrNoSubscription.
  ///
  /// In en, this message translates to:
  /// **'Open this chat from an active subscription'**
  String get chatErrNoSubscription;

  /// No description provided for @cwDays.
  ///
  /// In en, this message translates to:
  /// **'{days} days'**
  String cwDays(Object days);

  /// No description provided for @cwPlanMeta.
  ///
  /// In en, this message translates to:
  /// **'{exercises} exercises · {meals} meals'**
  String cwPlanMeta(Object exercises, Object meals);

  /// No description provided for @cwNewRequest.
  ///
  /// In en, this message translates to:
  /// **'NEW REQUEST'**
  String get cwNewRequest;

  /// No description provided for @cwPlanDay.
  ///
  /// In en, this message translates to:
  /// **'PLAN DAY'**
  String get cwPlanDay;

  /// No description provided for @cwGoal.
  ///
  /// In en, this message translates to:
  /// **'GOAL'**
  String get cwGoal;

  /// No description provided for @pwActivePlans.
  ///
  /// In en, this message translates to:
  /// **'Active Plans'**
  String get pwActivePlans;

  /// No description provided for @pwWorkoutsDone.
  ///
  /// In en, this message translates to:
  /// **'Workouts Done'**
  String get pwWorkoutsDone;

  /// No description provided for @pwTrainingTime.
  ///
  /// In en, this message translates to:
  /// **'Training Time'**
  String get pwTrainingTime;

  /// No description provided for @pwAccountSettings.
  ///
  /// In en, this message translates to:
  /// **'Account Settings'**
  String get pwAccountSettings;

  /// No description provided for @sePopularGoals.
  ///
  /// In en, this message translates to:
  /// **'Popular Goals'**
  String get sePopularGoals;

  /// No description provided for @seRecentSearches.
  ///
  /// In en, this message translates to:
  /// **'Recent Searches'**
  String get seRecentSearches;

  /// No description provided for @seClearAll.
  ///
  /// In en, this message translates to:
  /// **'Clear all'**
  String get seClearAll;

  /// No description provided for @seTrendingCoaches.
  ///
  /// In en, this message translates to:
  /// **'Trending Coaches'**
  String get seTrendingCoaches;

  /// No description provided for @sePrompt.
  ///
  /// In en, this message translates to:
  /// **'Search to see matching coaches.'**
  String get sePrompt;

  /// No description provided for @seFieldHint.
  ///
  /// In en, this message translates to:
  /// **'Search coaches, specialties...'**
  String get seFieldHint;

  /// No description provided for @seRecentEmpty.
  ///
  /// In en, this message translates to:
  /// **'Your recent searches will appear here.'**
  String get seRecentEmpty;

  /// No description provided for @csFindCoach.
  ///
  /// In en, this message translates to:
  /// **'Find your coach'**
  String get csFindCoach;

  /// No description provided for @csNoMatch.
  ///
  /// In en, this message translates to:
  /// **'No coaches match this filter yet.'**
  String get csNoMatch;

  /// No description provided for @csCount.
  ///
  /// In en, this message translates to:
  /// **'{count} coaches ready to train you — tap a pitch that fits.'**
  String csCount(Object count);

  /// No description provided for @csNoCoaches.
  ///
  /// In en, this message translates to:
  /// **'No coaches in this filter'**
  String get csNoCoaches;

  /// No description provided for @csNoCoachesBody.
  ///
  /// In en, this message translates to:
  /// **'Try another specialty, or browse everyone and save the coaches whose pitch stands out.'**
  String get csNoCoachesBody;

  /// No description provided for @csShowAll.
  ///
  /// In en, this message translates to:
  /// **'Show all coaches'**
  String get csShowAll;

  /// No description provided for @hsCoaches.
  ///
  /// In en, this message translates to:
  /// **'Coaches'**
  String get hsCoaches;

  /// No description provided for @hsPlans.
  ///
  /// In en, this message translates to:
  /// **'Plans'**
  String get hsPlans;

  /// No description provided for @hsLive.
  ///
  /// In en, this message translates to:
  /// **'Live'**
  String get hsLive;

  /// No description provided for @hsMarketplace.
  ///
  /// In en, this message translates to:
  /// **'Marketplace'**
  String get hsMarketplace;

  /// No description provided for @scMonthlyCoaching.
  ///
  /// In en, this message translates to:
  /// **'MONTHLY COACHING'**
  String get scMonthlyCoaching;

  /// No description provided for @scReadyPlan.
  ///
  /// In en, this message translates to:
  /// **'READY PLAN'**
  String get scReadyPlan;

  /// No description provided for @scActiveUntil.
  ///
  /// In en, this message translates to:
  /// **'Active until {date}'**
  String scActiveUntil(Object date);

  /// No description provided for @subMonthlyCoaching.
  ///
  /// In en, this message translates to:
  /// **'Monthly coaching'**
  String get subMonthlyCoaching;

  /// No description provided for @subReadyPlan.
  ///
  /// In en, this message translates to:
  /// **'Ready plan'**
  String get subReadyPlan;

  /// No description provided for @subUntil.
  ///
  /// In en, this message translates to:
  /// **'until {date}'**
  String subUntil(Object date);

  /// No description provided for @cplansTitle.
  ///
  /// In en, this message translates to:
  /// **'Training plans'**
  String get cplansTitle;

  /// No description provided for @cplansSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Publish plans clients can request. Add meals and exercises after you save a draft.'**
  String get cplansSubtitle;

  /// No description provided for @cplansEmpty.
  ///
  /// In en, this message translates to:
  /// **'No plans yet'**
  String get cplansEmpty;

  /// No description provided for @cplansEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Create a plan with a title and price, then add meals and exercises.'**
  String get cplansEmptyBody;

  /// No description provided for @fpTitle.
  ///
  /// In en, this message translates to:
  /// **'Forgot Password?'**
  String get fpTitle;

  /// No description provided for @fpSubtitle.
  ///
  /// In en, this message translates to:
  /// **'No worries! Enter your email and we will send you a reset link.'**
  String get fpSubtitle;

  /// No description provided for @fpSendLink.
  ///
  /// In en, this message translates to:
  /// **'Send Link'**
  String get fpSendLink;

  /// No description provided for @fpBackToLogin.
  ///
  /// In en, this message translates to:
  /// **'Back to Login'**
  String get fpBackToLogin;

  /// No description provided for @crReviews.
  ///
  /// In en, this message translates to:
  /// **'{rating} ({count} reviews)'**
  String crReviews(Object rating, Object count);

  /// No description provided for @crCoachPhoto.
  ///
  /// In en, this message translates to:
  /// **'Coach photo placeholder'**
  String get crCoachPhoto;

  /// No description provided for @fcPhotoPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Photo placeholder'**
  String get fcPhotoPlaceholder;

  /// No description provided for @fcSpecialist.
  ///
  /// In en, this message translates to:
  /// **'Specialist: {name}'**
  String fcSpecialist(Object name);

  /// No description provided for @fcBookNow.
  ///
  /// In en, this message translates to:
  /// **'Book Now'**
  String get fcBookNow;

  /// No description provided for @homeTodayPlan.
  ///
  /// In en, this message translates to:
  /// **'Today’s plan'**
  String get homeTodayPlan;

  /// No description provided for @homeSpecialtiesError.
  ///
  /// In en, this message translates to:
  /// **'Could not load specialties. Tap to retry.'**
  String get homeSpecialtiesError;

  /// No description provided for @homeNoCoaches.
  ///
  /// In en, this message translates to:
  /// **'No coaches are listed yet.'**
  String get homeNoCoaches;

  /// No description provided for @nfcAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get nfcAll;

  /// No description provided for @nfcMessages.
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get nfcMessages;

  /// No description provided for @spsTitle.
  ///
  /// In en, this message translates to:
  /// **'Browse by Specialty'**
  String get spsTitle;

  /// No description provided for @spsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose one or more specialties to find matching coaches.'**
  String get spsSubtitle;

  /// No description provided for @spsShow.
  ///
  /// In en, this message translates to:
  /// **'Show coaches'**
  String get spsShow;

  /// No description provided for @spsError.
  ///
  /// In en, this message translates to:
  /// **'Select at least one specialty.'**
  String get spsError;

  /// No description provided for @bfTopRated.
  ///
  /// In en, this message translates to:
  /// **'Top rated'**
  String get bfTopRated;

  /// No description provided for @bfOnline.
  ///
  /// In en, this message translates to:
  /// **'Online'**
  String get bfOnline;

  /// No description provided for @bfInPerson.
  ///
  /// In en, this message translates to:
  /// **'In-person'**
  String get bfInPerson;

  /// No description provided for @navSubs.
  ///
  /// In en, this message translates to:
  /// **'Subs'**
  String get navSubs;

  /// No description provided for @rpTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset Password'**
  String get rpTitle;

  /// No description provided for @rpNew.
  ///
  /// In en, this message translates to:
  /// **'New Password'**
  String get rpNew;

  /// No description provided for @rpConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm New Password'**
  String get rpConfirm;

  /// No description provided for @otpTitle.
  ///
  /// In en, this message translates to:
  /// **'Verify Your Number'**
  String get otpTitle;

  /// No description provided for @otpSentPrefix.
  ///
  /// In en, this message translates to:
  /// **'We sent a code to '**
  String get otpSentPrefix;

  /// No description provided for @otpDidntReceive.
  ///
  /// In en, this message translates to:
  /// **'Didn’t receive the code?'**
  String get otpDidntReceive;

  /// No description provided for @otpResend.
  ///
  /// In en, this message translates to:
  /// **'Resend Code in {seconds}s'**
  String otpResend(Object seconds);

  /// No description provided for @otpVerify.
  ///
  /// In en, this message translates to:
  /// **'Verify Code'**
  String get otpVerify;

  /// No description provided for @postCtaTitle.
  ///
  /// In en, this message translates to:
  /// **'Post Your Training Needs'**
  String get postCtaTitle;

  /// No description provided for @postCtaBody.
  ///
  /// In en, this message translates to:
  /// **'Describe your goals — coaches send you personalized offers, like Upwork.'**
  String get postCtaBody;

  /// No description provided for @postCtaButton.
  ///
  /// In en, this message translates to:
  /// **'Post'**
  String get postCtaButton;

  /// No description provided for @offerBadge.
  ///
  /// In en, this message translates to:
  /// **'20% OFF'**
  String get offerBadge;

  /// No description provided for @offerTitle.
  ///
  /// In en, this message translates to:
  /// **'First month with a Pro coach'**
  String get offerTitle;

  /// No description provided for @offerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Limited time — tap to claim'**
  String get offerSubtitle;

  /// No description provided for @authOrContinue.
  ///
  /// In en, this message translates to:
  /// **'OR CONTINUE WITH'**
  String get authOrContinue;

  /// No description provided for @authContinueWithGoogle.
  ///
  /// In en, this message translates to:
  /// **'CONTINUE WITH GOOGLE'**
  String get authContinueWithGoogle;

  /// No description provided for @authPleaseWait.
  ///
  /// In en, this message translates to:
  /// **'Please wait...'**
  String get authPleaseWait;

  /// No description provided for @pwdRuleLength.
  ///
  /// In en, this message translates to:
  /// **'At least 8 characters'**
  String get pwdRuleLength;

  /// No description provided for @pwdRuleUpper.
  ///
  /// In en, this message translates to:
  /// **'One uppercase letter & one number'**
  String get pwdRuleUpper;

  /// No description provided for @catCoaches.
  ///
  /// In en, this message translates to:
  /// **'{count} coaches'**
  String catCoaches(Object count);

  /// No description provided for @cpAvailability.
  ///
  /// In en, this message translates to:
  /// **'Availability'**
  String get cpAvailability;

  /// No description provided for @commonRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get commonRetry;

  /// No description provided for @commonLoadingBrand.
  ///
  /// In en, this message translates to:
  /// **'Loading FitLink…'**
  String get commonLoadingBrand;

  /// No description provided for @commonDays.
  ///
  /// In en, this message translates to:
  /// **'{count} days'**
  String commonDays(Object count);

  /// No description provided for @commonTrainingPlan.
  ///
  /// In en, this message translates to:
  /// **'Training plan'**
  String get commonTrainingPlan;

  /// No description provided for @commonClient.
  ///
  /// In en, this message translates to:
  /// **'Client'**
  String get commonClient;

  /// No description provided for @commonCertificate.
  ///
  /// In en, this message translates to:
  /// **'Certificate'**
  String get commonCertificate;

  /// No description provided for @commonTransformation.
  ///
  /// In en, this message translates to:
  /// **'Transformation'**
  String get commonTransformation;

  /// No description provided for @commonAvailable.
  ///
  /// In en, this message translates to:
  /// **'Available'**
  String get commonAvailable;

  /// No description provided for @commonChat.
  ///
  /// In en, this message translates to:
  /// **'Chat'**
  String get commonChat;

  /// No description provided for @commonStatusCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get commonStatusCompleted;

  /// No description provided for @commonStatusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get commonStatusCancelled;

  /// No description provided for @commonStatusPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get commonStatusPending;

  /// No description provided for @homeMotivationLabel.
  ///
  /// In en, this message translates to:
  /// **'TODAY\'S MOTIVATION'**
  String get homeMotivationLabel;

  /// No description provided for @homeMotivationQuote.
  ///
  /// In en, this message translates to:
  /// **'\"Success isn\'t always about greatness. It\'s about consistency.\"'**
  String get homeMotivationQuote;

  /// No description provided for @homeMotivationAttribution.
  ///
  /// In en, this message translates to:
  /// **'— Dwayne Johnson'**
  String get homeMotivationAttribution;

  /// No description provided for @ntAllCaughtUp.
  ///
  /// In en, this message translates to:
  /// **'You\'re all caught up'**
  String get ntAllCaughtUp;

  /// No description provided for @cpNoPublicPlans.
  ///
  /// In en, this message translates to:
  /// **'This coach has no public plans yet. You can still subscribe for monthly online coaching below.'**
  String get cpNoPublicPlans;

  /// No description provided for @cpReadyPlansBody.
  ///
  /// In en, this message translates to:
  /// **'Purchase a published plan at its listed price. Meals and workouts unlock after the coach accepts.'**
  String get cpReadyPlansBody;

  /// No description provided for @cpMonthlyOrHourly.
  ///
  /// In en, this message translates to:
  /// **'or {price}/hr'**
  String cpMonthlyOrHourly(Object price);

  /// No description provided for @planPriceDuration.
  ///
  /// In en, this message translates to:
  /// **'{price} · {days} days'**
  String planPriceDuration(Object price, Object days);

  /// No description provided for @pePriceRequired.
  ///
  /// In en, this message translates to:
  /// **'Price is required. Leave as draft until meals and exercises are ready, then set status to active.'**
  String get pePriceRequired;

  /// No description provided for @crAssignBody.
  ///
  /// In en, this message translates to:
  /// **'This assigns {plan} to {name} and cancels their previous active assignment.'**
  String crAssignBody(Object plan, Object name);

  /// No description provided for @crRejectBody.
  ///
  /// In en, this message translates to:
  /// **'{name} will not be assigned {plan}. This cannot be undone in the UI.'**
  String crRejectBody(Object name, Object plan);

  /// No description provided for @wsSubAssignPrompt.
  ///
  /// In en, this message translates to:
  /// **'Assign {title} to {name}? This cancels their previous active plan.'**
  String wsSubAssignPrompt(Object title, Object name);

  /// No description provided for @profileSaved.
  ///
  /// In en, this message translates to:
  /// **'Profile saved.'**
  String get profileSaved;

  /// No description provided for @cpRatingSaved.
  ///
  /// In en, this message translates to:
  /// **'Rating saved.'**
  String get cpRatingSaved;

  /// No description provided for @cpMonthlyRequested.
  ///
  /// In en, this message translates to:
  /// **'Monthly coaching requested. The coach will accept or decline.'**
  String get cpMonthlyRequested;

  /// No description provided for @cpPlanRequested.
  ///
  /// In en, this message translates to:
  /// **'Plan subscription requested. Track it under My Plans.'**
  String get cpPlanRequested;

  /// No description provided for @cpBioEmpty.
  ///
  /// In en, this message translates to:
  /// **'This coach has not added a bio yet.'**
  String get cpBioEmpty;

  /// No description provided for @cpCertifiedCoach.
  ///
  /// In en, this message translates to:
  /// **'Certified coach'**
  String get cpCertifiedCoach;

  /// No description provided for @bfOnlineAndInPerson.
  ///
  /// In en, this message translates to:
  /// **'Online & In-Person'**
  String get bfOnlineAndInPerson;

  /// No description provided for @seGoalBuildMuscle.
  ///
  /// In en, this message translates to:
  /// **'Build muscle'**
  String get seGoalBuildMuscle;

  /// No description provided for @seGoalLoseWeight.
  ///
  /// In en, this message translates to:
  /// **'Lose weight'**
  String get seGoalLoseWeight;

  /// No description provided for @seGoalStayFit.
  ///
  /// In en, this message translates to:
  /// **'Stay fit'**
  String get seGoalStayFit;

  /// No description provided for @seGoalEndurance.
  ///
  /// In en, this message translates to:
  /// **'Endurance'**
  String get seGoalEndurance;

  /// No description provided for @seGoalCalisthenics.
  ///
  /// In en, this message translates to:
  /// **'Calisthenics'**
  String get seGoalCalisthenics;

  /// No description provided for @seGoalBoxing.
  ///
  /// In en, this message translates to:
  /// **'Boxing'**
  String get seGoalBoxing;

  /// No description provided for @errNoInternet.
  ///
  /// In en, this message translates to:
  /// **'No internet connection. Check your connection and try again.'**
  String get errNoInternet;

  /// No description provided for @errTimeout.
  ///
  /// In en, this message translates to:
  /// **'The request took too long. Try again.'**
  String get errTimeout;

  /// No description provided for @errUnauthorized.
  ///
  /// In en, this message translates to:
  /// **'Your session ended. Sign in again.'**
  String get errUnauthorized;

  /// No description provided for @errForbidden.
  ///
  /// In en, this message translates to:
  /// **'You do not have access to this.'**
  String get errForbidden;

  /// No description provided for @errNotFound.
  ///
  /// In en, this message translates to:
  /// **'We could not find what you asked for.'**
  String get errNotFound;

  /// No description provided for @errGeneric.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Try again.'**
  String get errGeneric;

  /// No description provided for @errTooManyRequests.
  ///
  /// In en, this message translates to:
  /// **'Too many requests. Wait a moment and try again.'**
  String get errTooManyRequests;

  /// No description provided for @errCancel.
  ///
  /// In en, this message translates to:
  /// **'The request was cancelled.'**
  String get errCancel;

  /// No description provided for @errBadRequest.
  ///
  /// In en, this message translates to:
  /// **'The request could not be completed.'**
  String get errBadRequest;

  /// No description provided for @errServer.
  ///
  /// In en, this message translates to:
  /// **'The server had a problem. Try again.'**
  String get errServer;

  /// No description provided for @profileMember.
  ///
  /// In en, this message translates to:
  /// **'Member'**
  String get profileMember;

  /// No description provided for @seEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Find the coach that fits you'**
  String get seEmptyTitle;

  /// No description provided for @seEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Type a coach name or pick a goal above, and we\'ll match you with the right coach.'**
  String get seEmptyBody;

  /// No description provided for @seBrowseCoaches.
  ///
  /// In en, this message translates to:
  /// **'Browse coaches'**
  String get seBrowseCoaches;

  /// No description provided for @authOrFillDetails.
  ///
  /// In en, this message translates to:
  /// **'OR FILL IN YOUR DETAILS'**
  String get authOrFillDetails;

  /// No description provided for @profileCompleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Complete your profile'**
  String get profileCompleteTitle;

  /// No description provided for @profileCompleteSubtitle.
  ///
  /// In en, this message translates to:
  /// **'A few details and we can set up your plan.'**
  String get profileCompleteSubtitle;

  /// No description provided for @profileCompleteSave.
  ///
  /// In en, this message translates to:
  /// **'Save and continue'**
  String get profileCompleteSave;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
