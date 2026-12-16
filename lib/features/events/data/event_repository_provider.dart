import 'package:around/features/events/application/models/event.dart';
import 'package:around/features/events/application/repositories/event_repository.dart';
import 'package:around/shared/models/category.dart';
import 'package:around/shared/models/city.dart';
import 'package:around/shared/models/venue.dart';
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

    return .fromJson(data);
  }

  @override
  Future<List<City>> getCities() async {
    final data = await Supabase.instance.client
        .from("cities")
        .select()
        .order("name", ascending: true);

    return data.map((item) => City.fromJson(item)).toList();
  }

  @override
  Future<List<Category>> getCategories() async {
    final data = await Supabase.instance.client
        .from("categories")
        .select()
        .order("name", ascending: true);

    return data.map((item) => Category.fromJson(item)).toList();
  }

  @override
  Future<List<Venue>> getVenuesByCity(City city) async {
    final data = await Supabase.instance.client
        .from("venues")
        .select("*, cities ( name )")
        .eq("city_id", city.id)
        .eq("status", "published")
        .order("name", ascending: true);

    return data.map((item) => Venue.fromJson(item)).toList();
  }
}

final eventRepositoryProvider = Provider<EventRepository>((ref) {
  return _EventRepositoryImpl();
});
