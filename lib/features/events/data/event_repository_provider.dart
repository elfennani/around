import 'package:around/features/events/application/models/event.dart';
import 'package:around/features/events/application/repositories/event_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class _EventRepositoryImpl extends EventRepository {
  @override
  Future<Event> getEventById(String uuid) async {
    final data = await Supabase.instance.client
        .from("events")
        .select("""
        *,
        categories ( name ),
        cities ( name ),
        venues ( *, cities ( name ) ),
        event_images ( * )
      """)
        .eq("id", uuid)
        .single();
    print(data);

    return .fromJson(data);
  }
}

final eventRepositoryProvider = Provider<EventRepository>((ref) {
  return _EventRepositoryImpl();
});
