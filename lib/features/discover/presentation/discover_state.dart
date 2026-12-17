import 'package:around/features/discover/application/models/time_filter.dart';
import 'package:around/features/events/application/models/event.dart';
import 'package:around/shared/models/basic_event.dart';
import 'package:around/shared/models/basic_event.dart';
import 'package:around/shared/models/category.dart';
import 'package:around/shared/models/city.dart';
import 'package:around/shared/models/list_mode.dart';

class DiscoverState {
  final ListMode listMode;
  final TimeFilter timeFilter;
  final List<BasicEvent> events;
  final bool isLoading;
  final bool isError;
  final String? error;
  final City? city;
  final String searchQuery;
  final bool isFree;
  final Category? category;

  DiscoverState({
    required this.listMode,
    required this.timeFilter,
    required this.events,
    required this.isLoading,
    this.error,
    required this.isError,
    this.city,
    this.searchQuery = "",
    required this.isFree,
    this.category,
  });

  DiscoverState copyWith({
    ListMode? listMode,
    TimeFilter? timeFilter,
    List<BasicEvent>? events,
    bool? isLoading,
    bool? isError,
    String? error,
    City? city,
    bool resetCity = false,
    String? searchQuery,
    bool? isFree,
    Category? category,
    bool resetCategory = false,
  }) {
    return DiscoverState(
      listMode: listMode ?? this.listMode,
      timeFilter: timeFilter ?? this.timeFilter,
      events: events ?? this.events,
      isLoading: isLoading ?? this.isLoading,
      isError: isError ?? this.isError,
      error: error ?? this.error,
      searchQuery: searchQuery ?? this.searchQuery,
      city: resetCity ? null : (city ?? this.city),
      isFree: isFree ?? this.isFree,
      category: resetCategory ? null : (category ?? this.category),
    );
  }
}
