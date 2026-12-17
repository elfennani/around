import 'package:around/features/discover/application/models/time_filter.dart';
import 'package:around/features/discover/presentation/discover_state.dart';
import 'package:around/shared/models/basic_event.dart';
import 'package:around/shared/models/list_mode.dart';
import 'package:around/shared/providers/prefs_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final discoverViewModelProvider =
    NotifierProvider<DiscoverViewModel, DiscoverState>(DiscoverViewModel.new);

class DiscoverViewModel extends Notifier<DiscoverState> {
  late final SharedPreferences prefs;

  @override
  DiscoverState build() {
    prefs = ref.read(prefsProvider);
    final initialState = DiscoverState(
      listMode: prefs.getBool('list_mode_card') ?? true ? .card : .list,
      timeFilter: prefs.getTimeFilter(),
      events: .empty(),
      isLoading: true,
      isError: false,
      error: null,
    );

    // `.microtask` allows the async work to run after the current function ends
    // or returns. It is used here to avoid race condition (even though it is
    // theoretically impossible to happen here)
    Future.microtask(() => load(initialState: initialState));

    return initialState;
  }

  Future<void> load({DiscoverState? initialState}) async {
    try {
      state = (initialState ?? state).copyWith(isLoading: true, isError: false);
      final timeFilter = (initialState ?? state).timeFilter;
      final now = DateTime.now();

      var query = Supabase.instance.client
          .from('events')
          .select("""
            *,
            event_images ( * ),
            categories ( name )
          """)
          .eq("status", "published")
          .gte("starts_at", now.toIso8601String());

      if (timeFilter != TimeFilter.all) {
        query = query.lte(
          "starts_at",
          now.add(timeFilter.duration).toIso8601String(),
        );
      }

      final data = await query.order("starts_at", ascending: true);

      final events = data.map((event) => BasicEvent.fromJson(event)).toList();

      state = state.copyWith(isLoading: false, events: events);
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
        isError: true,
      );
    }
  }

  void setListMode(ListMode mode) {
    state = state.copyWith(listMode: mode);
    prefs.setBool("list_mode_card", mode == .card);
  }

  void setTimeFilter(TimeFilter timeFilter) {
    state = state.copyWith(timeFilter: timeFilter);
    prefs.setTimeFilter(timeFilter);
    load();
  }
}
