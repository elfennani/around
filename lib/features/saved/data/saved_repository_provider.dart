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

  @override
  Future<void> toggleSave(String eventUuid) async {
    if (!authRepository.isLoggedIn()) {
      throw Exception("User not authenticated");
    }

    final userId = supabase.auth.currentUser!.id;

    final savedEvents = await supabase
        .from("saved_events")
        .select()
        .eq("event_id", eventUuid)
        .eq("user_id", userId)
        .maybeSingle();

    if (savedEvents == null) {
      await supabase.from("saved_events").insert({
        "user_id": userId,
        "event_id": eventUuid,
      });
    } else {
      await supabase
          .from("saved_events")
          .delete()
          .eq("event_id", eventUuid)
          .eq("user_id", userId);
    }
  }
}

final savedRepositoryProvider = Provider<SavedRepository>(
  (ref) =>
      _SavedRepositoryImpl(authRepository: ref.read(authRepositoryProvider)),
);
