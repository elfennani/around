import 'event.dart';

abstract class EventRepository {
  Future<Event> getEventById(String uuid);
}
