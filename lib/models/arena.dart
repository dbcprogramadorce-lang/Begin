class Arena {
  final String id;
  final String name;
  final String image;
  final double rating;
  final int reviewCount;
  final double pricePerHour;
  final String distance;
  final String neighborhood;
  final List<String> tags;
  final bool isAvailable;
  final bool isLastSlot;
  final String type;
  final String capacity;
  final String structure;

  Arena({
    required this.id,
    required this.name,
    required this.image,
    required this.rating,
    required this.reviewCount,
    required this.pricePerHour,
    required this.distance,
    required this.neighborhood,
    required this.tags,
    this.isAvailable = false,
    this.isLastSlot = false,
    required this.type,
    required this.capacity,
    required this.structure,
  });
}

class Booking {
  final String id;
  final String arenaName;
  final String arenaImage;
  final String location;
  final String type;
  final String date;
  final String time;
  final String status;
  final bool isPast;

  Booking({
    required this.id,
    required this.arenaName,
    required this.arenaImage,
    required this.location,
    required this.type,
    required this.date,
    required this.time,
    required this.status,
    this.isPast = false,
  });
}
