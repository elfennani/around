import 'dart:convert';

import 'package:around/features/discover/application/models/time_filter.dart';
import 'package:around/features/discover/presentation/discover_state.dart';
import 'package:around/shared/models/basic_event.dart';
import 'package:around/shared/models/category.dart';
import 'package:around/shared/models/city.dart';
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
    final cityJson = prefs.getString("city_filter");
    final city = cityJson != null ? City.fromJson(jsonDecode(cityJson)) : null;

    final initialState = DiscoverState(
      listMode: prefs.getBool('list_mode_card') ?? true ? .card : .list,
      timeFilter: prefs.getTimeFilter(),
      city: city,
      events: .empty(),
      isLoading: true,
      isError: false,
      error: null,
      isFree: false,
    );

    // `.microtask` allows the async work to run after the current function ends
    // or returns. It is used here to avoid race condition (even though it is
    // theoretically impossible to happen here)
    Future.microtask(() => load(withState: initialState));

    return initialState;
  }

  Future<void> load({DiscoverState? withState}) async {
    try {
      state = (withState ?? state).copyWith(isLoading: true, isError: false);
      final timeFilter = (withState ?? state).timeFilter;
      final cityFilter = (withState ?? state).city;
      final categoryFilter = (withState ?? state).category;
      final isFreeFilter = (withState ?? state).isFree;
      final now = DateTime.now();

      // Artificial delay to showcase skeleton loaders :)
      await Future.delayed(.new(seconds: 1));

      var query = Supabase.instance.client
          .from('events')
          .select("""
            *,
            event_images ( * ),
            categories ( name ),
            venues!inner ( id, cities!inner ( id ) ) 
          """)
          .eq("status", "published")
          .gte("starts_at", now.toIso8601String());

      if (timeFilter != TimeFilter.all) {
        query = query.lte(
          "starts_at",
          now.add(timeFilter.duration).toIso8601String(),
        );
      }

      if (cityFilter != null) {
        query = query.eq("venues.cities.id", cityFilter.id);
      }

      if (categoryFilter != null) {
        query = query.eq("category_id", categoryFilter.id);
      }

      if (isFreeFilter) {
        query = query.eq("price", 0);
      }

      if (state.searchQuery.trim().isNotEmpty) {
        query = query.ilike('title', '%${state.searchQuery.trim()}%');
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

  void setCity(City? city) {
    state = state.copyWith(city: city, resetCity: city == null);
    if (city != null) {
      prefs.setString("city_filter", jsonEncode(city.toJson()));
    } else {
      prefs.remove("city_filter");
    }

    load();
  }

  // There's no need to persist these filters
  void setExtraFilters({Category? category, required bool isFree}) {
    state = state.copyWith(
      category: category,
      resetCategory: category == null,
      isFree: isFree,
    );

    load();
  }

  void setSearchQuery(String query) {
    state = state.copyWith(searchQuery: query);
    load();
  }
}
