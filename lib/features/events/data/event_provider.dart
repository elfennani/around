import 'package:around/features/events/application/models/event.dart';
import 'package:around/features/events/data/event_repository_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final eventProvider = FutureProvider.family<Event, String>((ref, uuid) async {
  final eventRepo = ref.read(eventRepositoryProvider);
  return eventRepo.getEventById(uuid);
});
