import 'package:around/features/saved/data/saved_repository_provider.dart';
import 'package:around/features/saved/data/saved_screen_state_provider.dart';
import 'package:flutter_riverpod/experimental/mutation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final saveEventMutation = Mutation();

Future<void> saveEventTransaction(
  MutationTransaction tx,
  WidgetRef ref,
  String uuid,
) async {
  final repo = tx.get(savedRepositoryProvider);

  await repo.toggleSave(uuid);
  ref.invalidate(savedScreenStateProvider, asReload: true);
}
