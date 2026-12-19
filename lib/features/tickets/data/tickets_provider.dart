// lib/features/tickets/data/tickets_provider.dart
import 'dart:convert';

import 'package:around/features/events/application/models/event.dart';
import 'package:around/features/tickets/application/models/ticket.dart';
import 'package:around/shared/providers/prefs_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

final ticketsProvider = NotifierProvider<TicketsNotifier, List<Ticket>>(
  TicketsNotifier.new,
);

class TicketsNotifier extends Notifier<List<Ticket>> {
  @override
  List<Ticket> build() {
    final prefs = ref.read(prefsProvider);
    final raw = prefs.getStringList("mock_tickets") ?? [];
    return raw.map((e) => Ticket.fromJson(jsonDecode(e))).toList();
  }

  Future<Ticket> bookTicket(Event event, int quantity) async {
    await Future.delayed(const Duration(milliseconds: 900));

    final id = const Uuid().v4();
    final ticket = Ticket(
      id: id,
      code: 'AROUND-${id.substring(0, 6).toUpperCase()}',
      eventId: event.id,
      eventTitle: event.title,
      eventImage: event.images.first,
      startsAt: event.startsAt,
      venueName: event.venue.name,
      city: event.city,
      unitPrice: event.price,
      quantity: quantity,
      purchasedAt: DateTime.now(),
    );

    final updated = [ticket, ...state];
    state = updated;

    final prefs = ref.read(prefsProvider);
    await prefs.setStringList(
      "mock_tickets",
      updated.map((t) => jsonEncode(t.toJson())).toList(),
    );

    return ticket;
  }

  Ticket? getTicketForEvent(String eventId) {
    for (final ticket in state) {
      if (ticket.eventId == eventId) return ticket;
    }
    return null;
  }
}
