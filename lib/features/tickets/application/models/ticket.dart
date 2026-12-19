// lib/features/tickets/application/ticket.dart
class Ticket {
  final String id;
  final String code;
  final String eventId;
  final String eventTitle;
  final String eventImage;
  final DateTime startsAt;
  final String venueName;
  final String city;
  final int unitPrice;
  final int quantity;
  final DateTime purchasedAt;

  const Ticket({
    required this.id,
    required this.code,
    required this.eventId,
    required this.eventTitle,
    required this.eventImage,
    required this.startsAt,
    required this.venueName,
    required this.city,
    required this.unitPrice,
    required this.quantity,
    required this.purchasedAt,
  });

  int get totalPrice => unitPrice * quantity;

  factory Ticket.fromJson(Map<String, dynamic> json) => Ticket(
    id: json['id'],
    code: json['code'],
    eventId: json['eventId'],
    eventTitle: json['eventTitle'],
    eventImage: json['eventImage'],
    startsAt: DateTime.parse(json['startsAt']),
    venueName: json['venueName'],
    city: json['city'],
    unitPrice: json['unitPrice'],
    quantity: json['quantity'],
    purchasedAt: DateTime.parse(json['purchasedAt']),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'code': code,
    'eventId': eventId,
    'eventTitle': eventTitle,
    'eventImage': eventImage,
    'startsAt': startsAt.toIso8601String(),
    'venueName': venueName,
    'city': city,
    'unitPrice': unitPrice,
    'quantity': quantity,
    'purchasedAt': purchasedAt.toIso8601String(),
  };
}