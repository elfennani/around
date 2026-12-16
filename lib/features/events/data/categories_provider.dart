import 'package:around/features/events/data/event_repository_provider.dart';
import 'package:around/shared/models/category.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final categoriesProvider = FutureProvider<List<Category>>((ref) async {
  final repo = ref.read(eventRepositoryProvider);

  return repo.getCategories();
});
