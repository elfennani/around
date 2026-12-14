import 'package:around/core/widgets/event_card.dart';
import 'package:around/core/widgets/list_mode_toggle.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../shared/models/basic_event.dart';
import '../data/discover_events_provider.dart';

class DiscoverScreen extends ConsumerWidget {
  const DiscoverScreen({super.key});

  Widget buildContent(AsyncValue<List<BasicEvent>> data) {
    if (data.hasError) {
      print(data.error);
      return Center(child: Text('Error loading events: ${data.error}'));
    } else if (!data.hasValue) {
      return Center(child: CircularProgressIndicator());
    } else {
      final events = data.value!;

      return ListView.separated(
        separatorBuilder: (_, _) => SizedBox(height: 16),
        itemCount: events.length,
        padding: EdgeInsets.all(16),
        itemBuilder: (context, index) {
          return EventCard(
            event: events[index],
            onTap: () => context.push("/event/${events[index].id}"),
          );
        },
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final events = ref.watch(discoverEventsProvider);

    return Scaffold(
      body: SafeArea(
        child: Column(
          spacing: 8,
          children: [
            Center(
              child: InkWell(
                borderRadius: BorderRadius.circular(999),
                onTap: () {},
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 4,
                    horizontal: 16,
                  ),
                  child: Column(
                    crossAxisAlignment: .center,
                    children: [
                      Text(
                        "Location",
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
                            "Morocco",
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
                    child: Material(
                      borderRadius: BorderRadius.circular(999),
                      color: theme.colorScheme.surfaceContainer,
                      child: InkWell(
                        onTap: () {},
                        borderRadius: BorderRadius.circular(999),
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(999),
                            border: BoxBorder.all(
                              color: theme.colorScheme.surfaceContainerHigh,
                            ),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              vertical: 8,
                              horizontal: 12,
                            ),
                            child: Row(
                              spacing: 8,
                              children: [
                                Icon(
                                  Icons.search,
                                  color: theme.colorScheme.onSurfaceVariant,
                                ),
                                Text(
                                  "Search...",
                                  style: TextStyle(
                                    color: theme.colorScheme.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Material(
                    color: theme.colorScheme.surfaceContainer,
                    borderRadius: BorderRadius.circular(999),
                    child: InkWell(
                      onTap: () {},
                      borderRadius: BorderRadius.circular(999),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Icon(Icons.tune),
                      ),
                    ),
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
                    onTap: () {},
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      child: Row(
                        spacing: 8,
                        children: [
                          Icon(Icons.calendar_month, size: 16),
                          Text("In 7 days", style: theme.textTheme.labelMedium),
                          Icon(Icons.keyboard_arrow_down, size: 16),
                        ],
                      ),
                    ),
                  ),

                  ListModeToggle(),
                ],
              ),
            ),

            Expanded(child: buildContent(events)),
          ],
        ),
      ),
    );
  }
}
