enum CoachesBrowseFilter {
  all,
  topRated,
  online,
  inPerson,
  strength,
  yoga,
  boxing,
  nutrition,
  crossfit,
  calisthenics,
}

extension CoachesBrowseFilterX on CoachesBrowseFilter {
  String get label {
    switch (this) {
      case CoachesBrowseFilter.all:
        return 'All';
      case CoachesBrowseFilter.topRated:
        return 'Top rated';
      case CoachesBrowseFilter.online:
        return 'Online';
      case CoachesBrowseFilter.inPerson:
        return 'In-person';
      case CoachesBrowseFilter.strength:
        return 'Strength';
      case CoachesBrowseFilter.yoga:
        return 'Yoga';
      case CoachesBrowseFilter.boxing:
        return 'Boxing';
      case CoachesBrowseFilter.nutrition:
        return 'Nutrition';
      case CoachesBrowseFilter.crossfit:
        return 'CrossFit';
      case CoachesBrowseFilter.calisthenics:
        return 'Calisthenics';
    }
  }
}
