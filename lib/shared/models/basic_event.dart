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

  // Used for skeleton loading
  static final samples = [
    BasicEvent(
      id: "event-1",
      title: "Oujda Music Festival",
      startsAt: DateTime.now().add(const Duration(days: 2)),
      category: "Music",
      price: 150,
      thumbnail: "https://picsum.photos/200/300",
    ),
    BasicEvent(
      id: "event-2",
      title: "Moroccan Street Food Festival",
      startsAt: DateTime.now().add(const Duration(days: 5)),
      category: "Food",
      price: 50,
      thumbnail: "https://picsum.photos/200/300",
    ),
    BasicEvent(
      id: "event-3",
      title: "Oujda 5K Charity Run",
      startsAt: DateTime.now().add(const Duration(days: 10)),
      category: "Sports",
      price: 30,
      thumbnail: "https://picsum.photos/200/300",
    ),
  ];
}
