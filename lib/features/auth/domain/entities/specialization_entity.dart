class SpecializationEntity {
  final int id;
  final String name;

  /// Arabic name stored by the backend, when an admin filled it in.
  final String? nameAr;

  /// Stable English slug the backend derives from [name].
  final String? slug;

  const SpecializationEntity({
    required this.id,
    required this.name,
    this.nameAr,
    this.slug,
  });
}
