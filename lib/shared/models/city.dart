class City {
  final String id;
  final String name;
  final String country;
  final double latitude;
  final double longitude;

  City({
    required this.id,
    required this.name,
    required this.country,
    required this.latitude,
    required this.longitude,
  });

  factory City.fromJson(Map<String, dynamic> json) {
    return City(
      id: json["id"],
      name: json["name"],
      country: json["country"],
      latitude: json["latitude"],
      longitude: json["longitude"],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "name": name,
      "country": country,
      "latitude": latitude,
      "longitude": longitude,
    };
  }
}
