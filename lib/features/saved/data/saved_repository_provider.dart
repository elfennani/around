import 'package:around/features/auth/application/auth_repository.dart';
import 'package:around/features/saved/application/saved_repository.dart';
import 'package:around/features/saved/application/saved_screen_state.dart';
import 'package:around/shared/models/basic_event.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../auth/data/auth_repository_provider.dart';

class _SavedRepositoryImpl extends SavedRepository {
  final supabase = Supabase.instance.client;
  final AuthRepository authRepository;

  _SavedRepositoryImpl({required this.authRepository});

  @override
  Future<SavedScreenState> getSaved() async {
    if (!authRepository.isLoggedIn()) {
      return SavedScreenNotAuthenticated();
    }

    final savedEvents = await supabase.from("saved_events").select("""
      *, 
      events (
        *,
        event_images ( * ),
        categories ( name )
      )
    """);

    final events = savedEvents
        .map((saved) => BasicEvent.fromJson(saved["events"]))
        .toList();

    return SavedScreenSuccess(events);
  }
}

final savedRepositoryProvider = Provider<SavedRepository>(
  (ref) =>
      _SavedRepositoryImpl(authRepository: ref.read(authRepositoryProvider)),
);
