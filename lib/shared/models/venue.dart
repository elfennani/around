import 'city.dart';

class Venue {
  final int id;
  final String name;
  final String address;
  final City city;
  final (double, double) coordinates;
  final String? image;

  const Venue({
    required this.id,
    required this.city,
    required this.name,
    required this.address,
    required this.coordinates,
    this.image,
  });

  factory Venue.fromJson(Map<String, dynamic> json) {
    return Venue(
      id: json["id"],
      city: City.fromJson(json["cities"]),
      name: json["name"],
      address: json["address"],
      coordinates: (json["latitude"], json["longitude"]),
      image: json["image_url"],
    );
  }

  @override
  String toString() {
    return "Venue (id: $id, name: $name, coordinates: (${coordinates.$1}, ${coordinates.$2})";
  }
}
