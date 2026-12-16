import 'dart:typed_data';

import 'package:around/shared/models/category.dart';
import 'package:around/shared/models/city.dart';

import '../../../../shared/models/venue.dart';
import '../models/event.dart';

abstract class EventRepository {
  Future<Event> getEventById(String uuid);

  Future<List<City>> getCities();

  Future<List<Category>> getCategories();

  Future<List<Venue>> getVenuesByCity(City city);

  Future<String> uploadEventImage(Uint8List data);

  Future<Venue> createVenue({
    required String name,
    required String address,
    required City city,
    required double latitude,
    required double longitude,
  });

  Future<void> createEvent({
    required List<String> images,
    required String title,
    required String description,
    required Category category,
    required int price,
    required String website,
    required DateTime startsAt,
    required Venue venue,
  });
}
