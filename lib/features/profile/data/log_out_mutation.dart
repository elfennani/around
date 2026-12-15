import 'package:around/features/auth/data/auth_repository_provider.dart';
import 'package:around/features/profile/data/profile_provider.dart';
import 'package:around/features/saved/data/saved_screen_state_provider.dart';
import 'package:flutter_riverpod/experimental/mutation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final logOutMutation = Mutation();

Future<void> logOutMutationAction(WidgetRef ref, MutationTransaction tx) async {
  final authRepo = tx.get(authRepositoryProvider);

  await authRepo.logOut();

  ref.invalidate(savedScreenStateProvider);
  ref.invalidate(profileProvider);
}
