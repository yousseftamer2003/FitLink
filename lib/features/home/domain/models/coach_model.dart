class CoachModel {
  const CoachModel({
    required this.id,
    required this.name,
    required this.specialty,
    required this.rating,
    required this.reviewCount,
    required this.pricePerHour,
    required this.isVerified,
    this.isTopRated = false,
    this.isFeatured = false,
    this.serviceType = 'Online & In-Person',
    this.headline,
    this.bio,
    this.imageUrl,
  });

  final String id;
  final String name;
  final String specialty;
  final double rating;
  final int reviewCount;
  final double pricePerHour;
  final bool isVerified;
  final bool isTopRated;
  final bool isFeatured;
  final String serviceType;
  /// Catchy one-liner coaches write so clients can tell them apart in a list.
  final String? headline;
  final String? bio;
  final String? imageUrl;

  String get pitch => headline ?? bio ?? specialty;

  bool get isOnline =>
      serviceType.toLowerCase().contains('online');

  bool get isInPerson =>
      serviceType.toLowerCase().contains('in-person') ||
      serviceType.toLowerCase().contains('in person');
}
