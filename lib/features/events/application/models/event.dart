import 'package:around/shared/models/basic_event.dart';

import '../../../../shared/models/venue.dart';

// TODO: Create standalone models for city and category
class Event {
  final String id;
  final String title;
  final DateTime startsAt;
  final String category;
  final int price;
  final String description;
  final String website;
  final String city;
  final Venue venue;
  final List<String> images;

  const Event({
    required this.id,
    required this.title,
    required this.startsAt,
    required this.category,
    required this.price,
    required this.description,
    required this.website,
    required this.city,
    required this.venue,
    required this.images,
  });

  factory Event.fromJson(Map<String, dynamic> json) {
    List<dynamic> images = json["event_images"];
    images.sort((a, b) => (a["order"] as int) - (b["order"] as int));
    final venue = Venue.fromJson(json["venues"]);

    return Event(
      id: json["id"],
      title: json["title"],
      startsAt: .parse(json["starts_at"]),
      category: json["categories"]["name"],
      price: json["price"],
      description: json["description"],
      website: json["website_url"],
      city: venue.city.name,
      venue: venue,
      images: images.map((image) => image["image_url"] as String).toList(),
    );
  }

  BasicEvent toBasic() {
    return BasicEvent(
      id: id,
      title: title,
      startsAt: startsAt,
      category: category,
      price: price,
      thumbnail: images[0],
    );
  }
}
