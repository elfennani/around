class BasicEvent {
  final String id;
  final String title;
  final DateTime startsAt;
  final String category;
  final int price;
  final String thumbnail;

  const BasicEvent({
    required this.id,
    required this.title,
    required this.startsAt,
    required this.category,
    required this.price,
    required this.thumbnail,
  });

  factory BasicEvent.fromJson(Map<String, dynamic> json) {
    List<dynamic> images = json["event_images"];
    images.sort((a, b) => (a["order"] as int) - (b["order"] as int));

    return BasicEvent(
      id: json['id'],
      title: json['title'] as String,
      startsAt: DateTime.parse(json['starts_at'] as String),
      category: json["categories"]["name"],
      price: json["price"],
      thumbnail: images[0]["image_url"],
    );
  }
}
