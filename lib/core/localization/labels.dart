import 'package:fitlink_user/core/constants/strings.dart';
import 'package:fitlink_user/features/coach_profile/domain/models/verification_status.dart';
import 'package:fitlink_user/features/coach_workspace/domain/models/coach_workspace_models.dart';
import 'package:fitlink_user/features/subscriptions/domain/entities/subscription_entity.dart';
import 'package:fitlink_user/l10n/generated/app_localizations.dart';
import 'package:flutter/widgets.dart';

/// Labels for the enums and stored values the app renders as text.
///
/// The enums live in the data layer, where no [AppLocalizations] is available,
/// so the wording is resolved here, next to the widget that shows it.

extension SubscriptionLabels on SubscriptionEntity {
  /// Title for this subscription in the active language.
  String displayTitle(AppLocalizations l10n) {
    if (type == SubscriptionType.monthly) {
      return l10n.wsSubMonthlyCoaching;
    }
    final title = planTitle?.trim();
    return title == null || title.isEmpty ? l10n.commonTrainingPlan : title;
  }

  /// Price with the app currency, or the stored text when it is not a number.
  String priceLabel(AppLocalizations l10n) {
    final value = double.tryParse(price ?? '');
    if (value == null) {
      final raw = price?.trim();
      return raw == null || raw.isEmpty ? '—' : raw;
    }
    return '${value.toStringAsFixed(0)} ${l10n.currencyEgp}';
  }
}

extension SubscriptionStatusLabels on SubscriptionStatus {
  String label(AppLocalizations l10n) => switch (this) {
    SubscriptionStatus.pending => l10n.statusPending,
    SubscriptionStatus.active => l10n.plansActive,
    SubscriptionStatus.rejected => l10n.statusRejected,
    SubscriptionStatus.cancelled => l10n.commonStatusCancelled,
  };
}

extension CoachAssignmentStatusLabels on CoachAssignmentStatus {
  String label(AppLocalizations l10n) => switch (this) {
    CoachAssignmentStatus.pending => l10n.statusPending,
    CoachAssignmentStatus.active => l10n.plansActive,
    CoachAssignmentStatus.rejected => l10n.statusRejected,
    CoachAssignmentStatus.completed => l10n.commonStatusCompleted,
    CoachAssignmentStatus.cancelled => l10n.commonStatusCancelled,
  };
}

extension CoachPlanStatusLabels on CoachPlanStatus {
  String label(AppLocalizations l10n) => switch (this) {
    CoachPlanStatus.draft => l10n.psDraft,
    CoachPlanStatus.active => l10n.plansActive,
    CoachPlanStatus.archived => l10n.psArchived,
  };
}

extension VerificationStatusLabels on VerificationStatus {
  String label(AppLocalizations l10n) => switch (this) {
    VerificationStatus.pending => l10n.commonStatusPending,
    VerificationStatus.verified => l10n.mccVerified,
  };
}

/// The backend sends the coach's spoken languages in English.
const Map<String, String> _arabicLanguages = {
  'arabic': 'العربية',
  'english': 'الإنجليزية',
  'french': 'الفرنسية',
  'german': 'الألمانية',
  'spanish': 'الإسبانية',
  'italian': 'الإيطالية',
  'turkish': 'التركية',
  'russian': 'الروسية',
  'hindi': 'الهندية',
  'urdu': 'الأردية',
};

extension DisplayNames on BuildContext {
  /// Name of a spoken language in the active language.
  String languageLabel(String name) {
    if (Localizations.localeOf(this).languageCode != 'ar') {
      return name;
    }
    return _arabicLanguages[name.trim().toLowerCase()] ?? name;
  }
}


/// Messages the app builds itself, before a widget can reach a translation.
///
/// Cubits run outside the widget tree, so they carry one of these codes and the
/// screen that shows the message resolves it in the active language. Server
/// messages stay plain text because the API already chose their wording.
enum AppMessage {
  chatAccount,
  chatOpen,
  chatTooLong,
  chatNoSubscription,
  coachRatingSaved,
  coachMonthlyRequested,
  coachPlanRequested,
  profileSaved;

  String resolve(AppLocalizations l10n) => switch (this) {
    AppMessage.chatAccount => l10n.chatErrLoadAccount,
    AppMessage.chatOpen => l10n.chatErrOpenChat,
    AppMessage.chatTooLong => l10n.chatErrTooLong,
    AppMessage.chatNoSubscription => l10n.chatErrNoSubscription,
    AppMessage.coachRatingSaved => l10n.cpRatingSaved,
    AppMessage.coachMonthlyRequested => l10n.cpMonthlyRequested,
    AppMessage.coachPlanRequested => l10n.cpPlanRequested,
    AppMessage.profileSaved => l10n.profileSaved,
  };
}

/// The API layer reports its failures as fixed English strings; translate the
/// ones the app itself produced, and leave server wording untouched.
extension ApiErrorText on String {
  String localizedApiError(AppLocalizations l10n) {
    if (this == ApiErrorConstants.noInternetError) {
      return l10n.errNoInternet;
    }
    if (this == ApiErrorConstants.timeoutError ||
        this == ApiErrorConstants.cacheError) {
      return l10n.errTimeout;
    }
    if (this == ApiErrorConstants.unauthorized) {
      return l10n.errUnauthorized;
    }
    if (this == ApiErrorConstants.forbidden) {
      return l10n.errForbidden;
    }
    if (this == ApiErrorConstants.notFound) {
      return l10n.errNotFound;
    }
    if (this == ApiErrorConstants.badRequest) {
      return l10n.errBadRequest;
    }
    if (this == ApiErrorConstants.internalServerError) {
      return l10n.errServer;
    }
    if (this == ApiErrorConstants.tooManyRequests) {
      return l10n.errTooManyRequests;
    }
    if (this == ApiErrorConstants.cancelError) {
      return l10n.errCancel;
    }
    if (this == ApiErrorConstants.defaultError) {
      return l10n.errGeneric;
    }
    return this;
  }
}
