// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get navHome => 'Home';

  @override
  String get navSearch => 'Search';

  @override
  String get navCoaches => 'Coaches';

  @override
  String get navProfile => 'Profile';

  @override
  String get onboardingSkip => 'Skip';

  @override
  String get onboardingNext => 'Next';

  @override
  String get onboardingGetStarted => 'Get Started';

  @override
  String get onboardingPage1Title => 'Your Fitness Journey\nStarts Here';

  @override
  String get onboardingPage1Subtitle =>
      'Find certified coaches across the Arab world and train on your terms.';

  @override
  String get onboardingStatCoaches => '500+ Coaches';

  @override
  String get onboardingStatArabWorld => 'Arab World';

  @override
  String get onboardingStatVerified => 'Verified Pros';

  @override
  String get onboardingPage2Title => 'Work with Professional\nCoaches';

  @override
  String get onboardingPage2Subtitle =>
      'Elite training tailored to your goals.';

  @override
  String get onboardingFeatureWorkoutTitle => 'Workout Plans';

  @override
  String get onboardingFeatureWorkoutSubtitle => 'Routines built for you.';

  @override
  String get onboardingFeatureNutritionTitle => 'Nutrition Plans';

  @override
  String get onboardingFeatureNutritionSubtitle => 'Fuel for performance.';

  @override
  String get onboardingFeatureFollowUpTitle => 'Daily Follow-up';

  @override
  String get onboardingFeatureFollowUpSubtitle => 'Chat with your coach.';

  @override
  String get onboardingPage3Title => 'Become a Coach';

  @override
  String get onboardingPage3Subtitle =>
      'Grow your fitness business and reach thousands of clients across the Arab world.';

  @override
  String get onboardingStatGrowRevenue => 'Grow Revenue';

  @override
  String get onboardingStatManageClients => 'Manage Clients';

  @override
  String get onboardingStatBuildBrand => 'Build Brand';

  @override
  String get roleChoosePath => 'Choose Your Path';

  @override
  String get roleQuestion => 'How would you like to use FitLink?';

  @override
  String get roleClientTitle => 'I am a Client';

  @override
  String get roleClientSubtitle => 'Find a coach and start training.';

  @override
  String get roleCoachTitle => 'I am a Coach';

  @override
  String get roleCoachSubtitle => 'Manage clients and grow your business.';

  @override
  String get roleContinue => 'Continue';

  @override
  String get authAlreadyHaveAccount => 'Already have an account? ';

  @override
  String get authLogin => 'Login';

  @override
  String get shareProfileLink => 'Share my profile link';

  @override
  String get shareProfileSubject => 'My FitLink profile';

  @override
  String shareProfileMessage(String url) {
    return 'Train with me on FitLink: $url';
  }

  @override
  String get shareLinkCopied => 'Link copied';

  @override
  String get shareLinkUnavailable => 'Your public link is not ready yet.';

  @override
  String get currencyEgp => 'EGP';

  @override
  String get languageToggleLabel => 'Language';

  @override
  String get authWelcomeBack => 'Welcome Back';

  @override
  String get authSignInSubtitle => 'Sign in to continue your journey.';

  @override
  String get authPhoneNumber => 'Phone Number';

  @override
  String get authPassword => 'Password';

  @override
  String get authForgotPassword => 'Forgot Password?';

  @override
  String get authPasswordRecoveryUnavailable =>
      'Password recovery is not available yet. Contact support if you need help signing in.';

  @override
  String get authSignIn => 'Sign In';

  @override
  String get authNoAccount => 'Don\'t have an account? ';

  @override
  String get authRegister => 'Register';

  @override
  String get authEnterCredentials =>
      'Please enter your phone number and password.';

  @override
  String get homeBrowseBySpecialty => 'Browse by Specialty';

  @override
  String get homeSeeAll => 'See All';

  @override
  String get homeFeaturedCoaches => 'Featured Coaches';

  @override
  String get homeTopRated => 'Top Rated This Week';

  @override
  String get homeSpecialtiesUnavailable =>
      'Specialties are not available yet. Try again.';

  @override
  String homeTodayDay(int day) {
    return 'Today · Day $day';
  }

  @override
  String homeMealsExercises(int meals, int exercises) {
    return '$meals meals · $exercises exercises';
  }

  @override
  String get homeGoodMorning => 'Good morning,';

  @override
  String get authMale => 'Male';

  @override
  String get authFemale => 'Female';

  @override
  String get authGoalLoseWeight => 'Lose Weight';

  @override
  String get authGoalBuildMuscle => 'Build Muscle';

  @override
  String get authGoalStayFit => 'Stay Fit';

  @override
  String get authGoalEndurance => 'Endurance';

  @override
  String get authLevelBeginner => 'Beginner';

  @override
  String get authLevelIntermediate => 'Intermediate';

  @override
  String get authLevelAdvanced => 'Advanced';

  @override
  String get authCreateAccount => 'Create Account';

  @override
  String get authCreateAccountSubtitle => 'Join the premier fitness community.';

  @override
  String get authFullName => 'Full Name';

  @override
  String get authNameHint => 'Name';

  @override
  String get authEmail => 'Email';

  @override
  String get authConfirmPassword => 'Confirm Password';

  @override
  String get authGender => 'Gender';

  @override
  String get authSelectGender => 'Select gender';

  @override
  String get authDateOfBirth => 'Date of Birth';

  @override
  String get authHeightCm => 'Height (cm)';

  @override
  String get authWeightKg => 'Weight (kg)';

  @override
  String get authGoal => 'Goal';

  @override
  String get authSelectGoal => 'Select your goal';

  @override
  String get authExperienceLevel => 'Experience Level';

  @override
  String get authSelectExperience => 'Select experience';

  @override
  String get authRegisterButton => 'Register';

  @override
  String get authFillRequired => 'Please fill in all required fields.';

  @override
  String get authPasswordsMismatch => 'Passwords do not match.';

  @override
  String get authAgreeTerms => 'Please agree to the Terms & Conditions.';

  @override
  String get authTermsAgreePrefix => 'I agree to the ';

  @override
  String get authTermsAndConditions => 'Terms & Conditions';

  @override
  String get authAnd => ' and ';

  @override
  String get authPrivacyPolicy => 'Privacy Policy';

  @override
  String get authTermsSuffix => ' of FitLink.';

  @override
  String get coachRegTitle => 'Create Coach Account';

  @override
  String get coachRegSubtitle => 'Submit your profile for admin approval.';

  @override
  String get coachRegNameHint => 'Your name';

  @override
  String get coachRegEmailLabel => 'Email Address';

  @override
  String get coachRegBio => 'Bio';

  @override
  String get coachRegBioHint => 'Tell clients about your coaching';

  @override
  String get coachRegYears => 'Years of Experience';

  @override
  String get coachRegMonthly => 'Monthly Subscription';

  @override
  String get coachRegSpecializations => 'Specializations';

  @override
  String get coachRegSpecializationsHint =>
      'Select one or more areas you coach in.';

  @override
  String get coachRegSpecializationsError =>
      'Could not load specializations. Tap to retry.';

  @override
  String get coachRegOnline => 'Available online';

  @override
  String get coachRegInPerson => 'Available in person';

  @override
  String get coachRegCertificate => 'Certificate';

  @override
  String get coachRegCertTitle => 'Certificate Title';

  @override
  String get coachRegCertTitleHint => 'Certified Personal Trainer';

  @override
  String get coachRegIssuer => 'Issuer';

  @override
  String get coachRegUploadImage => 'Upload image';

  @override
  String get coachRegMissingFields =>
      'Please fill in name, phone, password, and a certificate with an image.';

  @override
  String get coachRegPickSpecialization =>
      'Please select at least one specialization.';

  @override
  String get coachRegPriceRequired =>
      'Please enter a monthly subscription price.';

  @override
  String get coachRegSubmitted =>
      'Registration submitted. Your account is pending admin approval.';

  @override
  String get plansTitle => 'Plans & subscriptions';

  @override
  String get plansEmpty =>
      'You have no subscriptions or plans yet. Subscribe from a coach profile.';

  @override
  String get plansSubscriptions => 'Subscriptions';

  @override
  String get plansSubscriptionsHint =>
      'Monthly coaching and ready-made plans you requested from coaches.';

  @override
  String get plansNoSubscriptions => 'No subscriptions yet.';

  @override
  String get plansActive => 'Active';

  @override
  String get commonMessage => 'Message';

  @override
  String get commonCoach => 'Coach';

  @override
  String get plansPendingReview => 'Pending coach review';

  @override
  String get plansPastRequests => 'Past requests';

  @override
  String get plansAssigned => 'Assigned plans';

  @override
  String get plansNoAssignments => 'No active plan assignments.';

  @override
  String get commonPlan => 'Plan';

  @override
  String plansStatusDay(Object status, Object day) {
    return 'Status: $status · Day $day';
  }

  @override
  String get plansRequests => 'Plan requests';

  @override
  String get plansNoRequests => 'No pending plan requests.';

  @override
  String get plansPlanRequest => 'Plan request';

  @override
  String get plansDetails => 'Plan details';

  @override
  String get plansSummaryOnly => 'Summary only until the coach accepts.';

  @override
  String commonDay(Object day) {
    return 'Day $day';
  }

  @override
  String get plansMeals => 'Meals';

  @override
  String plansDayMeal(Object day, Object type) {
    return 'Day $day · $type';
  }

  @override
  String get plansExercises => 'Exercises';

  @override
  String plansDayExercise(Object day, Object sets, Object reps) {
    return 'Day $day · ${sets}x$reps';
  }

  @override
  String get wsSubDetails => 'Subscription details';

  @override
  String get wsSubNotFound => 'Subscription not found';

  @override
  String get wsSubType => 'TYPE';

  @override
  String get wsSubOffering => 'OFFERING';

  @override
  String get wsSubPrice => 'PRICE';

  @override
  String get wsSubClient => 'CLIENT';

  @override
  String get wsSubStatus => 'Status';

  @override
  String wsSubGoal(Object goal) {
    return 'Goal: $goal';
  }

  @override
  String wsSubMonthlyUntil(Object date) {
    return 'Monthly coaching runs until $date.';
  }

  @override
  String wsSubPlanStatus(Object status) {
    return 'This plan subscription is $status.';
  }

  @override
  String get wsSubReadyMade => 'Ready-made plan';

  @override
  String get wsSubMonthlyCoaching => 'Monthly online coaching';

  @override
  String get wsSubOnlineCoachingPlan => 'Online coaching plan';

  @override
  String get wsSubAcceptMonthly =>
      'Accept to start one month of online coaching at the saved price.';

  @override
  String get wsSubAcceptPlan =>
      'Accept to assign this plan and unlock meals and exercises for the client.';

  @override
  String get wsSubMessageClient => 'Message client';

  @override
  String get wsSubAcceptTitle => 'Accept subscription?';

  @override
  String get wsSubRejectTitle => 'Reject subscription?';

  @override
  String wsSubAcceptedFor(Object name) {
    return 'Accepted for $name';
  }

  @override
  String get wsSubRejected => 'Subscription rejected';

  @override
  String wsSubRejectWillNot(Object name, Object title) {
    return '$name will not receive $title.';
  }

  @override
  String wsSubAcceptPrompt(Object name, Object price) {
    return 'Start one month of online coaching with $name at $price?';
  }

  @override
  String get commonAccept => 'Accept';

  @override
  String get commonReject => 'Reject';

  @override
  String get commonCancel => 'Cancel';

  @override
  String get wsSubTheEndDate => 'the end date';

  @override
  String get wsSubClientFallback => 'Client';

  @override
  String get langEnglish => 'English';

  @override
  String get langArabic => 'Arabic';

  @override
  String get commonMessages => 'Messages';

  @override
  String get commonNotifications => 'Notifications';

  @override
  String get commonDelete => 'Delete';

  @override
  String get commonSubmitting => 'Submitting…';

  @override
  String get statusPending => 'Pending';

  @override
  String get statusRejected => 'Rejected';

  @override
  String get statusGetPlan => 'Get plan';

  @override
  String get profilePersonalInfo => 'Personal Information';

  @override
  String get profileLanguage => 'Language';

  @override
  String get profileLanguageHint => 'Choose the language the app shows.';

  @override
  String get profileDeleteAccount => 'Delete account';

  @override
  String get profileDeleteAccountTitle => 'Delete account?';

  @override
  String get profileDeleteAccountBody =>
      'This permanently deletes your account. Enter your password to confirm.';

  @override
  String get profileLogoutTitle => 'Log out?';

  @override
  String get profileLogoutClientBody =>
      'You will need to sign in again to access your account.';

  @override
  String get profileLogoutCoachBody =>
      'You will need to sign in again to access your coach workspace.';

  @override
  String get profileLogout => 'Logout';

  @override
  String get profileDeleteCoachTitle => 'Delete coach account?';

  @override
  String get profileDeleteCoachBody =>
      'Account deletion will be wired to the API later.';

  @override
  String get hubTitle => 'Coach profile';

  @override
  String hubYearsSpecializations(Object years, Object specializations) {
    return '$years years · $specializations';
  }

  @override
  String get hubHourly => 'Hourly';

  @override
  String get hubMonthly => 'Monthly';

  @override
  String get hubOnline => 'Online';

  @override
  String get hubInPerson => 'In person';

  @override
  String get hubCertificates => 'Certificates';

  @override
  String hubCertLine(Object title, Object issuer) {
    return '$title · $issuer';
  }

  @override
  String get hubEditPublicProfile => 'Edit public profile';

  @override
  String get hubSpecializations => 'Specializations & skills';

  @override
  String get cpAbout => 'About';

  @override
  String get cpSpecializations => 'Specializations';

  @override
  String get cpExperience => 'Experience';

  @override
  String get cpCertifications => 'Certifications';

  @override
  String get cpPlans => 'Plans';

  @override
  String get cpRateThisCoach => 'Rate this coach';

  @override
  String get cpPricing => 'Pricing';

  @override
  String get cpTransformations => 'Transformations';

  @override
  String get cpAwaitingVerification =>
      'This coach is awaiting identity verification.';

  @override
  String get cpRatingHint =>
      'Tap the stars to choose a rating. The submit button will appear after you select one.';

  @override
  String get cpSubmitRating => 'Submit rating';

  @override
  String cpYearsCoaching(Object years) {
    return '$years+ years coaching';
  }

  @override
  String get cpTitle => 'Coach Profile';

  @override
  String get cpFavoritesUnavailable =>
      'Favorites are not available in this API version.';

  @override
  String get cpSharingUnavailable => 'Sharing is not available yet.';

  @override
  String get cpBrowseReadyPlans => 'Browse ready plans';

  @override
  String get cpOnlineCoaching => 'Online coaching';

  @override
  String get cpSubscribe => 'Subscribe';

  @override
  String get cpReadyMadePlans => 'Ready-made plans';

  @override
  String get commonViewAll => 'View all';

  @override
  String get chSubtitle =>
      'Manage plans, subscription requests, and active clients.';

  @override
  String chPendingRequests(Object count, Object word) {
    return '$count pending $word';
  }

  @override
  String get chSubscriptionOne => 'subscription';

  @override
  String get chSubscriptionMany => 'subscriptions';

  @override
  String get chEarningsSubtitle => 'Monthly coaching and plan purchases';

  @override
  String get chActivePlans => 'Active plans';

  @override
  String get chPendingSubscriptions => 'Pending subscriptions';

  @override
  String get chActiveClients => 'Active clients';

  @override
  String get chQuickActions => 'Quick actions';

  @override
  String get chCreatePlan => 'Create plan';

  @override
  String get chRequests => 'Requests';

  @override
  String get chClients => 'Clients';

  @override
  String get chEditProfile => 'Edit profile';

  @override
  String get chLatestRequests => 'Latest requests';

  @override
  String get chNoPendingRequests =>
      'No pending requests. Published plans will appear here when clients request them.';

  @override
  String chHelloCoach(Object name) {
    return 'Hello, Coach $name';
  }

  @override
  String chNotificationsUnread(Object count) {
    return 'Notifications, $count unread';
  }

  @override
  String get crNotFound => 'Request not found';

  @override
  String get crDetails => 'Request details';

  @override
  String get crPlanLabel => 'PLAN';

  @override
  String get crTheBrief => 'The brief';

  @override
  String get crAcceptHint =>
      'The client requested this plan. Accept to assign it and unlock full details for them.';

  @override
  String get crAcceptTitle => 'Accept this request?';

  @override
  String crAssignedTo(Object name) {
    return 'Assigned to $name';
  }

  @override
  String get crRejectTitle => 'Reject this request?';

  @override
  String get crRejected => 'Request rejected';

  @override
  String get commonAdd => 'Add';

  @override
  String get commonName => 'Name';

  @override
  String get commonEmail => 'Email';

  @override
  String get commonBio => 'Bio';

  @override
  String get pdNotFound => 'Plan not found';

  @override
  String get pdEditPlan => 'Edit plan';

  @override
  String get pdNoDescription => 'No description yet.';

  @override
  String pdDays(Object days) {
    return '$days days';
  }

  @override
  String get pdNoExercises =>
      'No exercises yet. Add day, sets, reps, muscle group, and equipment.';

  @override
  String pdExerciseLine(Object day, Object name) {
    return 'Day $day · $name';
  }

  @override
  String get pdNoMeals =>
      'No meals yet. Add a day number, name, and meal type.';

  @override
  String pdMealLine(Object day, Object type) {
    return 'Day $day · $type';
  }

  @override
  String pdMacros(Object calories, Object protein, Object carbs, Object fat) {
    return '$calories kcal · P$protein C$carbs F$fat';
  }

  @override
  String get pdNotes => 'Notes';

  @override
  String get pdDeletePlan => 'Delete plan';

  @override
  String pdDeleteTitle(Object title) {
    return 'Delete $title?';
  }

  @override
  String get pdDeleteBody =>
      'This removes the plan and its meals and exercises from this workspace.';

  @override
  String get pdAddMeal => 'Add meal';

  @override
  String get pdDayNumber => 'Day number';

  @override
  String get pdSaveMeal => 'Save meal';

  @override
  String get pdAddExercise => 'Add exercise';

  @override
  String get pdSaveExercise => 'Save exercise';

  @override
  String get epTitle => 'Edit coach profile';

  @override
  String get epSubtitle =>
      'These fields match the coach profile API. Photo and intro video will upload later.';

  @override
  String get epFullName => 'Full name';

  @override
  String get epPhone => 'Phone';

  @override
  String get epYears => 'Years of experience';

  @override
  String get epHourlyPrice => 'Hourly price';

  @override
  String get epMonthlyPrice => 'Monthly subscription price';

  @override
  String get epAvailability => 'Availability days';

  @override
  String get epSkills => 'Skills (comma separated)';

  @override
  String get epSaveProfile => 'Save profile';

  @override
  String get peTitlePriceRequired => 'Title and price are required.';

  @override
  String get peCreatePlan => 'Create plan';

  @override
  String get peTitle => 'Title';

  @override
  String get peTitleHint => '4-week fat loss';

  @override
  String get pePrice => 'Price';

  @override
  String get peDescription => 'Description';

  @override
  String get peDescriptionHint => 'What this plan includes';

  @override
  String get peGoal => 'Goal';

  @override
  String get peGoalHint => 'Lose weight';

  @override
  String get peDuration => 'Duration (days)';

  @override
  String get peLevel => 'Experience level';

  @override
  String get peLevelHint => 'Beginner';

  @override
  String get peNotes => 'Notes';

  @override
  String get peNotesHint => 'Internal coaching notes';

  @override
  String get peStatus => 'Status';

  @override
  String get peSave => 'Save plan';

  @override
  String ntUnreadUpdates(Object count) {
    return '$count unread updates';
  }

  @override
  String get ntSubtitle => 'Booking, message, and payment updates';

  @override
  String get ntFindCoach => 'Find a coach';

  @override
  String get ntToday => 'TODAY';

  @override
  String get ntEarlier => 'EARLIER';

  @override
  String get ntEmptyAll =>
      'When a coach replies, confirms a session, or a payment lands, it will show up here.';

  @override
  String get ntEmptyMessages =>
      'No message alerts right now. Replies from coaches will land in this filter.';

  @override
  String get commonBack => 'Back';

  @override
  String get ntMarkAllRead => 'Mark all read';

  @override
  String get ntMarkAsRead => 'Mark as read';

  @override
  String get profileEditTitle => 'Edit Profile';

  @override
  String get profileEditSubtitle => 'Update your photo and personal details.';

  @override
  String get profileLocation => 'Location';

  @override
  String get profileSaveChanges => 'Save Changes';

  @override
  String get profilePhotoLater =>
      'Photo upload will be available in a later update.';

  @override
  String get ntNew => 'NEW';

  @override
  String get ntRead => 'Read';

  @override
  String get ntUnread => 'Unread';

  @override
  String get ntBookingTag => 'BOOKING';

  @override
  String get ntMessagesTag => 'MESSAGES';

  @override
  String get ntPaymentTag => 'PAYMENT';

  @override
  String get ntFitlinkTag => 'FITLINK';

  @override
  String get ntJustNow => 'Just now';

  @override
  String ntMinutesAgo(Object count) {
    return '${count}m ago';
  }

  @override
  String ntHoursAgo(Object count) {
    return '${count}h ago';
  }

  @override
  String get ntYesterday => 'Yesterday';

  @override
  String ntDaysAgo(Object count) {
    return '${count}d ago';
  }

  @override
  String get nfcReminders => 'Reminders';

  @override
  String get nfcAnnouncements => 'Announcements';

  @override
  String get ntReminderTag => 'REMINDER';

  @override
  String get ntEmptyReminders =>
      'No reminders right now. The daily workout reminder will land here.';

  @override
  String get ntEmptyAnnouncements => 'No announcements from FitLink right now.';

  @override
  String get mtBreakfast => 'Breakfast';

  @override
  String get mtLunch => 'Lunch';

  @override
  String get mtDinner => 'Dinner';

  @override
  String get mtSnack => 'Snack';

  @override
  String get mtPreWorkout => 'Pre-workout';

  @override
  String get mtPostWorkout => 'Post-workout';

  @override
  String get mgChest => 'Chest';

  @override
  String get mgBack => 'Back';

  @override
  String get mgLegs => 'Legs';

  @override
  String get mgShoulders => 'Shoulders';

  @override
  String get mgArms => 'Arms';

  @override
  String get mgCore => 'Core';

  @override
  String get mgFullBody => 'Full body';

  @override
  String get eqBodyweight => 'Bodyweight';

  @override
  String get eqDumbbell => 'Dumbbell';

  @override
  String get eqBar => 'Bar';

  @override
  String get eqMachine => 'Machine';

  @override
  String get eqNone => 'None';

  @override
  String get psDraft => 'Draft';

  @override
  String get psArchived => 'Archived';

  @override
  String get filterAll => 'All';

  @override
  String pdExerciseMeta(
    Object sets,
    Object reps,
    Object rest,
    Object muscle,
    Object equipment,
  ) {
    return '$sets×$reps · ${rest}s rest · $muscle · $equipment';
  }

  @override
  String get ccSubtitle => 'People currently assigned to one of your plans.';

  @override
  String get ccSearchHint => 'Search clients by name or goal...';

  @override
  String ccShowingResults(Object query) {
    return 'Showing results for “$query”';
  }

  @override
  String get ccNoClients => 'No assigned clients';

  @override
  String get ccNoClientsBody =>
      'Accept a plan request to assign a client. You can also assign a plan later from the API.';

  @override
  String get ccSearchTitle => 'Search clients';

  @override
  String get ccSearchFieldHint => 'Name, goal, or plan';

  @override
  String get ccSearch => 'Search';

  @override
  String get crqNoPending => 'No pending requests';

  @override
  String get crqNoActive => 'No active subscriptions';

  @override
  String get crqNoSubs => 'No subscriptions';

  @override
  String get crqNewHere => 'New requests will show here.';

  @override
  String get crqAcceptedHere => 'Accepted subscriptions will show here.';

  @override
  String get crqHistoryHere => 'Subscription history will show here.';

  @override
  String get cpwNoCerts => 'No certifications added yet.';

  @override
  String cpwCertLine(Object issuer, Object year) {
    return '$issuer · $year';
  }

  @override
  String get cpwGallerySoon => 'Transformation gallery coming soon.';

  @override
  String get cpwBefore => 'Before';

  @override
  String get cpwAfter => 'After';

  @override
  String get cpwMonthlyPlan => 'Monthly coaching plan';

  @override
  String get cpwMonthlyPlanBody =>
      'Includes programming, check-ins & chat support';

  @override
  String cpwReviews(Object count) {
    return '$count reviews';
  }

  @override
  String get cpwYears => 'Years';

  @override
  String mccReviews(Object count) {
    return '($count reviews)';
  }

  @override
  String mccViewProfileOf(Object name) {
    return 'View $name profile';
  }

  @override
  String get mccViewProfile => 'View Profile';

  @override
  String mccScheduleWith(Object name) {
    return 'Schedule with $name';
  }

  @override
  String get mccVerified => 'Verified';

  @override
  String get mccTopRated => 'Top Rated';

  @override
  String mccRemoveSaved(Object name) {
    return 'Remove $name from saved';
  }

  @override
  String mccSave(Object name) {
    return 'Save $name';
  }

  @override
  String get trsSubtitle => 'Based on client reviews this week';

  @override
  String get trsTopPick => 'Top Pick';

  @override
  String get trsViewCoach => 'View Coach';

  @override
  String srCoachesFound(Object count) {
    return '$count Coaches Found';
  }

  @override
  String get srSubtitle =>
      'Top-tier experts matching your fitness goals and schedule.';

  @override
  String get srEmpty => 'No coaches match this search yet.';

  @override
  String get srLoading => 'Loading…';

  @override
  String get srLoadMore => 'Load More Results';

  @override
  String get srSpecialtiesUnavailable =>
      'Specialties are not available yet. Try again.';

  @override
  String get chatLivePaused => 'Live updates paused. New messages still send.';

  @override
  String chatSayHello(Object name) {
    return 'Say hello to $name';
  }

  @override
  String get chatPhotoTooLarge => 'Photos must be 5 MB or smaller';

  @override
  String get chatPhoto => 'Photo';

  @override
  String chatSeen(Object time) {
    return '$time · Seen';
  }

  @override
  String get chatSendPhoto => 'Send a photo';

  @override
  String get chatMessageHint => 'Message';

  @override
  String get chatSend => 'Send';

  @override
  String get convEmpty =>
      'No chats yet. Messaging opens after a coach accepts your subscription.';

  @override
  String get convNoMessages => 'No messages yet';

  @override
  String get convChat => 'Chat';

  @override
  String get convUnpin => 'Unpin';

  @override
  String get convPin => 'Pin';

  @override
  String get chatErrLoadAccount => 'Could not load your account';

  @override
  String get chatErrOpenChat => 'Could not open chat';

  @override
  String get chatErrTooLong => 'Message must be 5000 characters or less';

  @override
  String get chatErrNoSubscription =>
      'Open this chat from an active subscription';

  @override
  String cwDays(Object days) {
    return '$days days';
  }

  @override
  String cwPlanMeta(Object exercises, Object meals) {
    return '$exercises exercises · $meals meals';
  }

  @override
  String get cwNewRequest => 'NEW REQUEST';

  @override
  String get cwPlanDay => 'PLAN DAY';

  @override
  String get cwGoal => 'GOAL';

  @override
  String get pwActivePlans => 'Active Plans';

  @override
  String get pwWorkoutsDone => 'Workouts Done';

  @override
  String get pwTrainingTime => 'Training Time';

  @override
  String get pwAccountSettings => 'Account Settings';

  @override
  String get sePopularGoals => 'Popular Goals';

  @override
  String get seRecentSearches => 'Recent Searches';

  @override
  String get seClearAll => 'Clear all';

  @override
  String get seTrendingCoaches => 'Trending Coaches';

  @override
  String get sePrompt => 'Search to see matching coaches.';

  @override
  String get seFieldHint => 'Search coaches, specialties...';

  @override
  String get seRecentEmpty => 'Your recent searches will appear here.';

  @override
  String get csFindCoach => 'Find your coach';

  @override
  String get csNoMatch => 'No coaches match this filter yet.';

  @override
  String csCount(Object count) {
    return '$count coaches ready to train you — tap a pitch that fits.';
  }

  @override
  String get csNoCoaches => 'No coaches in this filter';

  @override
  String get csNoCoachesBody =>
      'Try another specialty, or browse everyone and save the coaches whose pitch stands out.';

  @override
  String get csShowAll => 'Show all coaches';

  @override
  String get hsCoaches => 'Coaches';

  @override
  String get hsPlans => 'Plans';

  @override
  String get hsLive => 'Live';

  @override
  String get hsMarketplace => 'Marketplace';

  @override
  String get scMonthlyCoaching => 'MONTHLY COACHING';

  @override
  String get scReadyPlan => 'READY PLAN';

  @override
  String scActiveUntil(Object date) {
    return 'Active until $date';
  }

  @override
  String get subMonthlyCoaching => 'Monthly coaching';

  @override
  String get subReadyPlan => 'Ready plan';

  @override
  String subUntil(Object date) {
    return 'until $date';
  }

  @override
  String get cplansTitle => 'Training plans';

  @override
  String get cplansSubtitle =>
      'Publish plans clients can request. Add meals and exercises after you save a draft.';

  @override
  String get cplansEmpty => 'No plans yet';

  @override
  String get cplansEmptyBody =>
      'Create a plan with a title and price, then add meals and exercises.';

  @override
  String get fpTitle => 'Forgot Password?';

  @override
  String get fpSubtitle =>
      'No worries! Enter your email and we will send you a reset link.';

  @override
  String get fpSendLink => 'Send Link';

  @override
  String get fpBackToLogin => 'Back to Login';

  @override
  String crReviews(Object rating, Object count) {
    return '$rating ($count reviews)';
  }

  @override
  String get crCoachPhoto => 'Coach photo placeholder';

  @override
  String get fcPhotoPlaceholder => 'Photo placeholder';

  @override
  String fcSpecialist(Object name) {
    return 'Specialist: $name';
  }

  @override
  String get fcBookNow => 'Book Now';

  @override
  String get homeTodayPlan => 'Today’s plan';

  @override
  String get homeSpecialtiesError =>
      'Could not load specialties. Tap to retry.';

  @override
  String get homeNoCoaches => 'No coaches are listed yet.';

  @override
  String get nfcAll => 'All';

  @override
  String get nfcMessages => 'Messages';

  @override
  String get spsTitle => 'Browse by Specialty';

  @override
  String get spsSubtitle =>
      'Choose one or more specialties to find matching coaches.';

  @override
  String get spsShow => 'Show coaches';

  @override
  String get spsError => 'Select at least one specialty.';

  @override
  String get bfTopRated => 'Top rated';

  @override
  String get bfOnline => 'Online';

  @override
  String get bfInPerson => 'In-person';

  @override
  String get navSubs => 'Subs';

  @override
  String get rpTitle => 'Reset Password';

  @override
  String get rpNew => 'New Password';

  @override
  String get rpConfirm => 'Confirm New Password';

  @override
  String get otpTitle => 'Verify Your Number';

  @override
  String get otpSentPrefix => 'We sent a code to ';

  @override
  String get otpDidntReceive => 'Didn’t receive the code?';

  @override
  String otpResend(Object seconds) {
    return 'Resend Code in ${seconds}s';
  }

  @override
  String get otpVerify => 'Verify Code';

  @override
  String get postCtaTitle => 'Post Your Training Needs';

  @override
  String get postCtaBody =>
      'Describe your goals — coaches send you personalized offers, like Upwork.';

  @override
  String get postCtaButton => 'Post';

  @override
  String get offerBadge => '20% OFF';

  @override
  String get offerTitle => 'First month with a Pro coach';

  @override
  String get offerSubtitle => 'Limited time — tap to claim';

  @override
  String get authOrContinue => 'OR CONTINUE WITH';

  @override
  String get authContinueWithGoogle => 'CONTINUE WITH GOOGLE';

  @override
  String get authPleaseWait => 'Please wait...';

  @override
  String get pwdRuleLength => 'At least 8 characters';

  @override
  String get pwdRuleUpper => 'One uppercase letter & one number';

  @override
  String catCoaches(Object count) {
    return '$count coaches';
  }

  @override
  String get cpAvailability => 'Availability';

  @override
  String get commonRetry => 'Retry';

  @override
  String get commonLoadingBrand => 'Loading FitLink…';

  @override
  String commonDays(Object count) {
    return '$count days';
  }

  @override
  String get commonTrainingPlan => 'Training plan';

  @override
  String get commonClient => 'Client';

  @override
  String get commonCertificate => 'Certificate';

  @override
  String get commonTransformation => 'Transformation';

  @override
  String get commonAvailable => 'Available';

  @override
  String get commonChat => 'Chat';

  @override
  String get commonStatusCompleted => 'Completed';

  @override
  String get commonStatusCancelled => 'Cancelled';

  @override
  String get commonStatusPending => 'Pending';

  @override
  String get homeMotivationLabel => 'TODAY\'S MOTIVATION';

  @override
  String get homeMotivationQuote =>
      '\"Success isn\'t always about greatness. It\'s about consistency.\"';

  @override
  String get homeMotivationAttribution => '— Dwayne Johnson';

  @override
  String get ntAllCaughtUp => 'You\'re all caught up';

  @override
  String get cpNoPublicPlans =>
      'This coach has no public plans yet. You can still subscribe for monthly online coaching below.';

  @override
  String get cpReadyPlansBody =>
      'Purchase a published plan at its listed price. Meals and workouts unlock after the coach accepts.';

  @override
  String cpMonthlyOrHourly(Object price) {
    return 'or $price/hr';
  }

  @override
  String planPriceDuration(Object price, Object days) {
    return '$price · $days days';
  }

  @override
  String get pePriceRequired =>
      'Price is required. Leave as draft until meals and exercises are ready, then set status to active.';

  @override
  String crAssignBody(Object plan, Object name) {
    return 'This assigns $plan to $name and cancels their previous active assignment.';
  }

  @override
  String crRejectBody(Object name, Object plan) {
    return '$name will not be assigned $plan. This cannot be undone in the UI.';
  }

  @override
  String wsSubAssignPrompt(Object title, Object name) {
    return 'Assign $title to $name? This cancels their previous active plan.';
  }

  @override
  String get profileSaved => 'Profile saved.';

  @override
  String get cpRatingSaved => 'Rating saved.';

  @override
  String get cpMonthlyRequested =>
      'Monthly coaching requested. The coach will accept or decline.';

  @override
  String get cpPlanRequested =>
      'Plan subscription requested. Track it under My Plans.';

  @override
  String get cpBioEmpty => 'This coach has not added a bio yet.';

  @override
  String get cpCertifiedCoach => 'Certified coach';

  @override
  String get bfOnlineAndInPerson => 'Online & In-Person';

  @override
  String get seGoalBuildMuscle => 'Build muscle';

  @override
  String get seGoalLoseWeight => 'Lose weight';

  @override
  String get seGoalStayFit => 'Stay fit';

  @override
  String get seGoalEndurance => 'Endurance';

  @override
  String get seGoalCalisthenics => 'Calisthenics';

  @override
  String get seGoalBoxing => 'Boxing';

  @override
  String get errNoInternet =>
      'No internet connection. Check your connection and try again.';

  @override
  String get errTimeout => 'The request took too long. Try again.';

  @override
  String get errUnauthorized => 'Your session ended. Sign in again.';

  @override
  String get errForbidden => 'You do not have access to this.';

  @override
  String get errNotFound => 'We could not find what you asked for.';

  @override
  String get errGeneric => 'Something went wrong. Try again.';

  @override
  String get errTooManyRequests =>
      'Too many requests. Wait a moment and try again.';

  @override
  String get errCancel => 'The request was cancelled.';

  @override
  String get errBadRequest => 'The request could not be completed.';

  @override
  String get errServer => 'The server had a problem. Try again.';

  @override
  String get profileMember => 'Member';

  @override
  String get seEmptyTitle => 'Find the coach that fits you';

  @override
  String get seEmptyBody =>
      'Type a coach name or pick a goal above, and we\'ll match you with the right coach.';

  @override
  String get seBrowseCoaches => 'Browse coaches';

  @override
  String get authOrFillDetails => 'OR FILL IN YOUR DETAILS';

  @override
  String get profileCompleteTitle => 'Complete your profile';

  @override
  String get profileCompleteSubtitle =>
      'A few details and we can set up your plan.';

  @override
  String get profileCompleteSave => 'Save and continue';
}
