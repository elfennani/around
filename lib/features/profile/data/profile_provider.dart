import 'package:around/features/profile/application/proflle_state.dart';
import 'package:around/features/profile/data/profile_repository_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final profileProvider = FutureProvider<ProfileState>((ref) {
  final repo = ref.read(profileRepositoryProvider);

  return repo.getProfile();
});
