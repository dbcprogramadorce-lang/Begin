class Arena {
  final String id;
  final String name;
  final String imageUrl;
  final double rating;
  final String location;
  final double pricePerHour;
  final List<String> availableSports;

  Arena({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.rating,
    required this.location,
    required this.pricePerHour,
    required this.availableSports,
  });
}
