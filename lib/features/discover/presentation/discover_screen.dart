import 'dart:math';

import 'package:around/core/extensions/String+Capitalize.dart';
import 'package:around/core/widgets/event_card.dart';
import 'package:around/core/widgets/event_list_item.dart';
import 'package:around/core/widgets/list_mode_toggle.dart';
import 'package:around/features/discover/application/models/time_filter.dart';
import 'package:around/features/discover/presentation/discover_view_model.dart';
import 'package:around/features/events/data/cities_provider.dart';
import 'package:around/features/events/presentation/create_event/widgets/category_dropdown.dart';
import 'package:around/l10n/app_localizations.dart';
import 'package:around/shared/models/basic_event.dart';
import 'package:around/shared/models/category.dart';
import 'package:around/shared/models/city.dart';
import 'package:flutter_debouncer/flutter_debouncer.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../saved/application/saved_screen_state.dart';
import '../../saved/data/save_event_mutation.dart';
import '../../saved/data/saved_screen_state_provider.dart';

class _OtherFiltersSheet extends ConsumerStatefulWidget {
  const _OtherFiltersSheet({super.key});

  @override
  ConsumerState<_OtherFiltersSheet> createState() => __OtherFiltersSheetState();
}

class __OtherFiltersSheetState extends ConsumerState<_OtherFiltersSheet> {
  int randomKey = Random().nextInt(9999);

  Category? category;
  bool free = false;

  @override
  void initState() {
    super.initState();
    final state = ref.read(discoverViewModelProvider);
    category = state.category;
    free = state.isFree;
  }

  void onConfirm() {
    ref
        .read(discoverViewModelProvider.notifier)
        .setExtraFilters(isFree: free, category: category);
  }

  @override
  Widget build(BuildContext context) {
    final intl = AppLocalizations.of(context)!;

    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 24.0, horizontal: 24),
      child: Column(
        crossAxisAlignment: .stretch,
        mainAxisSize: MainAxisSize.min,
        spacing: 16,
        children: [
          Column(
            crossAxisAlignment: .stretch,
            mainAxisSize: MainAxisSize.min,
            spacing: 8,
            children: [
              Text(
                intl.filters,
                style: Theme.of(context).textTheme.labelMedium,
              ),
              Divider(
                color: Theme.of(context).colorScheme.outline
                    .withValues(alpha: 0.5),
              ),
            ],
          ),

          Column(
            crossAxisAlignment: .stretch,
            spacing: 4,
            children: [
              Row(
                mainAxisAlignment: .spaceBetween,
                children: [
                  Text(
                    intl.category_label,
                    style: theme.textTheme.labelLarge?.copyWith(height: 1),
                  ),
                  InkWell(
                    onTap: () => setState(() {
                      randomKey = Random().nextInt(9999);
                      category = null;
                    }),
                    borderRadius: .circular(999),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8.0,
                        vertical: 6,
                      ),
                      child: Text(
                        intl.remove_category_filter,
                        style: theme.textTheme.labelMedium?.copyWith(
                          height: 1,
                          color: theme.colorScheme.primary,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              CategoryDropdown(
                key: ValueKey(randomKey),
                initialState: category,
                onChange: (cat) => setState(() {
                  category = cat;
                }),
              ),
            ],
          ),

          Row(
            crossAxisAlignment: .center,
            spacing: 8,
            children: [
              Switch(
                value: free,
                onChanged: (value) {
                  setState(() {
                    free = value;
                  });
                },
              ),
              Text(
                intl.free_events_label,
                style: theme.textTheme.labelLarge?.copyWith(height: 1),
              ),
            ],
          ),

          SizedBox(
            width: .infinity,
            height: 48,
            child: FilledButton(
              style: ButtonStyle(),
              onPressed: () {
                onConfirm();
                Navigator.pop(context);
              },
              child: Row(
                mainAxisAlignment: .center,
                crossAxisAlignment: .center,
                spacing: 8,
                children: [
                  Icon(Icons.check, size: 16),
                  Text(
                    intl.confirm_filters,
                    style: theme.textTheme.labelLarge?.copyWith(
                      fontSize: 14,
                      color: theme.colorScheme.onPrimary,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// `ref.watch` doesn't trigger a rerender inside the builder function
class _CitySelectorSheet extends ConsumerWidget {
  const _CitySelectorSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final citiesState = ref.watch(citiesProvider);
    final intl = AppLocalizations.of(context)!;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 24.0, horizontal: 12),
      child: Column(
        crossAxisAlignment: .stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0),
            child: Column(
              crossAxisAlignment: .stretch,
              mainAxisSize: MainAxisSize.min,
              spacing: 8,
              children: [
                Text(
                  intl.city_label,
                  style: Theme.of(context).textTheme.labelMedium,
                ),
                Divider(
                  color: Theme.of(context).colorScheme.outline
                      .withValues(alpha: 0.5),
                  height: 1,
                  thickness: 1,
                ),
              ],
            ),
          ),

          if (citiesState.isLoading && !citiesState.hasValue)
            AspectRatio(
              aspectRatio: 3,
              child: Center(child: CircularProgressIndicator()),
            ),

          if (citiesState.hasValue)
            TextButton(
              onPressed: () {
                ref.read(discoverViewModelProvider.notifier).setCity(null);
                Navigator.pop(context);
              },
              child: SizedBox(
                width: .infinity,
                child: Text(intl.morocco_label),
              ),
            ),

          for (final city in citiesState.value ?? <City>[])
            TextButton(
              onPressed: () {
                ref.read(discoverViewModelProvider.notifier).setCity(city);
                Navigator.pop(context);
              },
              child: SizedBox(
                width: .infinity,
                child: Text(city.name.capitalize()),
              ),
            ),
        ],
      ),
    );
  }
}

class DiscoverScreen extends ConsumerWidget {
  DiscoverScreen({super.key});

  final TextEditingController searchController = TextEditingController();
  final Debouncer _debouncer = Debouncer();

  void handleSearchChange(WidgetRef ref) {
    const duration = Duration(milliseconds: 300);
    _debouncer.debounce(
      duration: duration,
      onDebounce: () {
        ref
            .read(discoverViewModelProvider.notifier)
            .setSearchQuery(searchController.text);
      },
    );
  }

  Widget buildContent(BuildContext context, WidgetRef ref) {
    final state = ref.watch(discoverViewModelProvider);
    final intl = AppLocalizations.of(context)!;

    if (state.isError) {
      return Center(
        child: Text('${intl.events_loading_error}: ${state.error}'),
      );
    } else {
      final events = state.isLoading ? BasicEvent.samples : state.events;

      return Skeletonizer(
        enabled: state.isLoading,
        child: ListView.separated(
          separatorBuilder: (_, _) =>
              SizedBox(height: state.listMode == .card ? 16 : 0),
          itemCount: events.length,
          padding: EdgeInsets.symmetric(
            vertical: state.listMode == .card ? 16 : 8,
            horizontal: state.listMode == .card ? 16 : 0,
          ),
          itemBuilder: (context, index) {
            final event = events[index];
            final saveEventMutationById = saveEventMutation(event.id);
            final saveEventState = ref.watch(saveEventMutationById);
            final savedScreenState = ref.watch(savedScreenStateProvider);

            final isSaved =
                savedScreenState.hasValue &&
                savedScreenState.requireValue is SavedScreenSuccess &&
                (savedScreenState.requireValue as SavedScreenSuccess).events
                    .any((ev) => ev.id == event.id);

            final isPending =
                !savedScreenState.hasValue ||
                savedScreenState.requireValue is SavedScreenNotAuthenticated ||
                saveEventState.isPending ||
                savedScreenState.isRefreshing;

            if (state.listMode == .card) {
              return EventCard(
                event: event,
                onTap: () => context.push("/event/${event.id}"),
                saved: isSaved,
                onSave: isPending
                    ? null
                    : () => saveEventMutationById.run(
                        ref,
                        (tx) async =>
                            await saveEventTransaction(tx, ref, event.id),
                      ),
              );
            } else {
              return EventListItem(
                event: event,
                onTap: () => context.push("/event/${event.id}"),
                saved: isSaved,
                onSave: isPending
                    ? null
                    : () => saveEventMutationById.run(
                        ref,
                        (tx) async =>
                            await saveEventTransaction(tx, ref, event.id),
                      ),
              );
            }
          },
        ),
      );
    }
  }

  void onShowCityFilterBottomSheet(BuildContext context, WidgetRef ref) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Theme.of(context).colorScheme.surface,
      builder: (context) => _CitySelectorSheet(),
    );
  }

  void onOtherFiltersBottomSheet(BuildContext context, WidgetRef ref) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Theme.of(context).colorScheme.surface,
      builder: (context) => _OtherFiltersSheet(),
    );
  }

  void onShowTimeFilterBottomSheet(BuildContext context, WidgetRef ref) {
    final intl = AppLocalizations.of(context)!;

    showModalBottomSheet(
      context: context,
      backgroundColor: Theme.of(context).colorScheme.surface,
      builder: (context) => SizedBox(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 24.0, horizontal: 12),
          child: Column(
            crossAxisAlignment: .stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12.0),
                child: Column(
                  crossAxisAlignment: .stretch,
                  mainAxisSize: MainAxisSize.min,
                  spacing: 8,
                  children: [
                    Text(
                      intl.time_range,
                      style: Theme.of(context).textTheme.labelMedium,
                    ),
                    Divider(
                      color: Theme.of(context).colorScheme.outline
                          .withValues(alpha: 0.5),
                    ),
                  ],
                ),
              ),

              for (final timeFilter in TimeFilter.values)
                TextButton(
                  onPressed: () {
                    ref
                        .read(discoverViewModelProvider.notifier)
                        .setTimeFilter(timeFilter);
                    Navigator.pop(context);
                  },
                  child: SizedBox(
                    width: .infinity,
                    child: Text(timeFilter.label(context)),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final state = ref.watch(discoverViewModelProvider);
    final intl = AppLocalizations.of(context)!;

    return Scaffold(
      body: SafeArea(
        child: Column(
          spacing: 8,
          children: [
            Center(
              child: InkWell(
                borderRadius: BorderRadius.circular(999),
                onTap: () => onShowCityFilterBottomSheet(context, ref),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 4,
                    horizontal: 16,
                  ),
                  child: Column(
                    crossAxisAlignment: .center,
                    children: [
                      Text(
                        intl.location,
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),

                      Row(
                        mainAxisAlignment: .center,
                        mainAxisSize: .min,
                        crossAxisAlignment: .center,
                        spacing: 4,
                        children: [
                          Icon(
                            Icons.location_pin,
                            size: 16,
                            color: theme.colorScheme.primary,
                          ),
                          Text(
                            state.city == null
                                ? intl.morocco_label
                                : "${state.city!.name.capitalize()}, ${intl.morocco_label}",
                            style: theme.textTheme.titleSmall?.copyWith(
                              color: theme.colorScheme.primary,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                spacing: 8,
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 40,
                      child: TextField(
                        style: theme.textTheme.bodyMedium?.copyWith(height: 1),
                        controller: searchController,
                        onChanged: (_) => handleSearchChange(ref),
                        decoration: InputDecoration(
                          prefixIcon: Transform.translate(
                            offset: .new(4, 0),
                            child: Icon(Icons.search, size: 24),
                          ),
                          border: OutlineInputBorder(
                            borderRadius: .circular(999),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: .circular(999),
                            borderSide: BorderSide(
                              color: theme.colorScheme.primary,
                            ),
                          ),
                          prefixIconConstraints: BoxConstraints.tight(
                            .new(40, 24),
                          ),
                          hintText: intl.search_field_placeholder,
                          contentPadding: .symmetric(vertical: 14),
                          hintStyle: theme.textTheme.bodyMedium?.copyWith(
                            height: 1,
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Stack(
                    children: [
                      Material(
                        color: state.category != null || state.isFree
                            ? theme.colorScheme.primary.withValues(alpha: 0.1)
                            : theme.colorScheme.surfaceContainer,
                        borderRadius: BorderRadius.circular(999),
                        child: InkWell(
                          onTap: () => onOtherFiltersBottomSheet(context, ref),
                          borderRadius: BorderRadius.circular(999),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Icon(Icons.tune),
                          ),
                        ),
                      ),
                      if (state.category != null || state.isFree)
                        Positioned(
                          top: 0,
                          right: 0,
                          child: Container(
                            width: 12,
                            height: 12,
                            decoration: BoxDecoration(
                              color: theme.colorScheme.primary,
                              borderRadius: .circular(999),
                            ),
                            child: Center(
                              child: Text(
                                ((state.category != null ? 1 : 0) +
                                        (state.isFree ? 1 : 0))
                                    .toString(),
                                style: TextStyle(
                                  fontSize: 8,
                                  color: theme.colorScheme.onPrimary,
                                  fontWeight: .w900,
                                ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.only(left: 16, right: 16),
              child: Row(
                mainAxisAlignment: .spaceBetween,
                children: [
                  InkWell(
                    borderRadius: BorderRadius.circular(999),
                    onTap: () => onShowTimeFilterBottomSheet(context, ref),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      child: Row(
                        spacing: 8,
                        children: [
                          Icon(Icons.calendar_month, size: 16),
                          Text(
                            state.timeFilter.label(context),
                            style: theme.textTheme.labelMedium,
                          ),
                          Icon(Icons.keyboard_arrow_down, size: 16),
                        ],
                      ),
                    ),
                  ),

                  ListModeToggle(
                    value: state.listMode,
                    onChange: (mode) => ref
                        .read(discoverViewModelProvider.notifier)
                        .setListMode(mode),
                  ),
                ],
              ),
            ),

            Expanded(child: buildContent(context, ref)),
          ],
        ),
      ),
    );
  }
}
