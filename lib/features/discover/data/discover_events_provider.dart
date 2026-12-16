import 'package:around/shared/models/basic_event.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final discoverEventsProvider = FutureProvider<List<BasicEvent>>((ref) async {
  final events = await Supabase.instance.client
      .from('events')
      .select("""
      *,
      event_images ( * ),
      categories ( name )
    """)
      .eq("status", "published");

  return events.map((event) => BasicEvent.fromJson(event)).toList();
});
