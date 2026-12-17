enum PropertyType { apartment, house, studio }

class Property {
  final String id;
  final String title;
  final String description;
  final String city;
  final String address;
  final double price;
  final double area;
  final int bedrooms;
  final int bathrooms;
  final PropertyType type;
  final List<String> images;
  final String ownerId;
  final bool isAvailable;

  const Property({
    required this.id,
    required this.title,
    required this.description,
    required this.city,
    required this.address,
    required this.price,
    required this.area,
    required this.bedrooms,
    required this.bathrooms,
    required this.type,
    required this.images,
    required this.ownerId,
    this.isAvailable = true,
  });
}
