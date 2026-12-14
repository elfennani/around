import 'package:around/features/events/application/event.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final eventProvider = FutureProvider.family<Event, String>((ref, uuid) async {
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
});
