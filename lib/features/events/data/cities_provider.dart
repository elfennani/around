import 'package:around/features/events/data/event_repository_provider.dart';
import 'package:around/shared/models/city.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final citiesProvider = FutureProvider<List<City>>((ref) async {
  final repo = ref.read(eventRepositoryProvider);

  return repo.getCities();
});
