import 'package:around/features/saved/application/saved_screen_state.dart';
import 'package:around/features/saved/data/saved_repository_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final savedScreenStateProvider = FutureProvider<SavedScreenState>((ref) async {
  final repo = ref.read(savedRepositoryProvider);
  return repo.getSaved();
});
