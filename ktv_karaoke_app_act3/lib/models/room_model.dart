// Room Model for KTV Rooms with specifications and images
// Used in reservation screen for room selection

class RoomModel {
  final String id;
  final String name;
  final int capacity;
  final double pricePerHour;
  final List<String> features;
  final String imageUrl;

  RoomModel({
    required this.id,
    required this.name,
    required this.capacity,
    required this.pricePerHour,
    required this.features,
    required this.imageUrl,
  });
}
