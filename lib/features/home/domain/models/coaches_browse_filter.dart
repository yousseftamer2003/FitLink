import 'package:fitlink_user/l10n/generated/app_localizations.dart';

enum CoachesBrowseFilter { all, topRated, online, inPerson }

extension CoachesBrowseFilterX on CoachesBrowseFilter {
  String label(AppLocalizations l10n) {
    switch (this) {
      case CoachesBrowseFilter.all:
        return l10n.nfcAll;
      case CoachesBrowseFilter.topRated:
        return l10n.bfTopRated;
      case CoachesBrowseFilter.online:
        return l10n.bfOnline;
      case CoachesBrowseFilter.inPerson:
        return l10n.bfInPerson;
    }
  }
}
