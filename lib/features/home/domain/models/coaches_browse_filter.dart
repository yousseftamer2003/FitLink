enum CoachesBrowseFilter { all, topRated, online, inPerson }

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
    }
  }
}
