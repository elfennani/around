import 'package:around/shared/models/category.dart';
import 'package:around/shared/models/city.dart';

import '../../../../shared/models/venue.dart';
import '../models/event.dart';

abstract class EventRepository {
  Future<Event> getEventById(String uuid);

  Future<List<City>> getCities();

  Future<List<Category>> getCategories();

  Future<List<Venue>> getVenuesByCity(City city);
}
