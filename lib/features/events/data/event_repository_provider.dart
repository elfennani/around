import 'dart:io';
import 'dart:typed_data';

import 'package:around/features/auth/application/auth_repository.dart';
import 'package:around/features/auth/data/auth_repository_provider.dart';
import 'package:around/features/events/application/models/event.dart';
import 'package:around/features/events/application/repositories/event_repository.dart';
import 'package:around/shared/models/category.dart';
import 'package:around/shared/models/city.dart';
import 'package:around/shared/models/venue.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:platform_image_converter/platform_image_converter.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';

class _EventRepositoryImpl extends EventRepository {
  final SupabaseClient supabase = Supabase.instance.client;

  final AuthRepository authRepository;

  new(this.authRepository);

  @override
  Future<Event> getEventById(String uuid) async {
    // Artificial delay to show loading skeleton
    await Future.delayed(.new(seconds: 2));

    final data = await supabase
        .from("events")
        .select("""
        *,
        categories ( name ),
        venues ( *, cities ( * ) ),
        event_images ( * )
      """)
        .eq("id", uuid)
        .order("order", referencedTable: "event_images")
        .single();

    return .fromJson(data);
  }

  @override
  Future<List<City>> getCities() async {
    final data = await supabase
        .from("cities")
        .select()
        .order("name", ascending: true);

    return data.map((item) => City.fromJson(item)).toList();
  }

  @override
  Future<List<Category>> getCategories() async {
    final data = await supabase
        .from("categories")
        .select()
        .order("name", ascending: true);

    return data.map((item) => Category.fromJson(item)).toList();
  }

  @override
  Future<List<Venue>> getVenuesByCity(City city) async {
    final data = await supabase
        .from("venues")
        .select("*, cities ( * )")
        .eq("city_id", city.id)
        .eq("status", "published")
        .order("name", ascending: true);

    return data.map((item) => Venue.fromJson(item)).toList();
  }

  @override
  Future<String> uploadEventImage(Uint8List data) async {
    if (!authRepository.isLoggedIn()) {
      throw Exception("Unauthenticated");
    }

    final resizedData = await ImageConverter.convert(
      inputData: data,
      format: OutputFormat.png,
    );

    final user = supabase.auth.currentUser!;
    final filePath = '${user.id}/${Uuid().v4()}.png';

    final String _ = await supabase.storage
        .from('events')
        .uploadBinary(
          filePath,
          resizedData,
          fileOptions: const FileOptions(upsert: true),
        );

    final avatarUrl = supabase.storage.from("events").getPublicUrl(filePath);

    return avatarUrl;
  }

  @override
  Future<Venue> createVenue({
    required String name,
    required String address,
    required City city,
    required double latitude,
    required double longitude,
  }) async {
    final data = await supabase
        .from("venues")
        .insert({
          "name": name,
          "address": address,
          "city_id": city.id,
          "latitude": latitude,
          "longitude": longitude,
          "status": "pending",
          "image_url": null, // TODO: Implement image upload for venues
        })
        .select("*, cities ( * )")
        .single();

    return Venue.fromJson(data);
  }

  @override
  Future<void> createEvent({
    required List<String> images,
    required String title,
    required String description,
    required Category category,
    required int price,
    required String website,
    required DateTime startsAt,
    required Venue venue,
  }) async {
    if (!authRepository.isLoggedIn()) {
      throw Exception("Unauthenticated");
    }

    final event = await supabase
        .from('events')
        .insert({
          'title': title.trim(),
          'description': description.trim(),
          'category_id': category.id,
          'venue_id': venue.id,
          'organizer_id': supabase.auth.currentUser!.id,
          'starts_at': startsAt.toUtc().toIso8601String(),
          'price': price,
          'website_url': website.trim(),
          'status': 'pending',
        })
        .select('id')
        .single();

    final eventId = event['id'] as String;

    if (images.isEmpty) return;

    final imageRows = [
      for (var index = 0; index < images.length; index++)
        {'event_id': eventId, 'order': index, 'image_url': images[index]},
    ];

    await supabase.from('event_images').insert(imageRows);
  }
}

final eventRepositoryProvider = Provider<EventRepository>((ref) {
  return _EventRepositoryImpl(ref.read(authRepositoryProvider));
});
