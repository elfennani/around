import 'dart:ui';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/extensions/String+DateDisplayFormat.dart';

class DiscoverScreen extends StatefulWidget {
  const DiscoverScreen({super.key});

  @override
  State<DiscoverScreen> createState() => _DiscoverScreenState();
}

class _DiscoverScreenState extends State<DiscoverScreen> {
  final _future = Supabase.instance.client.from('events').select("""
      *,
      event_images ( * ),
      categories ( name )
    """);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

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

                  Material(
                    color: theme.colorScheme.surfaceContainer,
                    borderRadius: BorderRadius.circular(999),
                    child: Padding(
                      padding: const EdgeInsets.all(4.0),
                      child: Row(
                        spacing: 4,
                        children: [
                          InkWell(
                            onTap: () {},
                            borderRadius: BorderRadius.circular(999),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              child: Icon(Icons.list, size: 16),
                            ),
                          ),
                          Material(
                            color: theme.colorScheme.surfaceContainerLowest,
                            shadowColor: Colors.black.withAlpha(
                              (0.1 * 255).toInt(),
                            ),
                            elevation: 2,
                            borderRadius: BorderRadius.circular(999),
                            child: InkWell(
                              onTap: () {},
                              borderRadius: BorderRadius.circular(999),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 4,
                                ),
                                child: Icon(
                                  Icons.calendar_view_day_outlined,
                                  size: 16,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: FutureBuilder(
                future: _future,
                builder: (context, snapshot) {
                  if (snapshot.hasError) {
                    print(snapshot.error);
                    return Center(
                      child: Text('Error loading events: ${snapshot.error}'),
                    );
                  } else if (!snapshot.hasData) {
                    return Center(child: CircularProgressIndicator());
                  }

                  final events = snapshot.data!;

                  return ListView.separated(
                    separatorBuilder: (_, _) => SizedBox(height: 16),
                    itemCount: events.length,
                    padding: EdgeInsets.all(16),
                    itemBuilder: (context, index) {
                      final event = events[index];
                      final isFree = event["price"] == 0;
                      List<dynamic> images = event["event_images"];
                      images.sort(
                        (a, b) => (a["order"] as int) - (b["order"] as int),
                      );

                      return ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: AspectRatio(
                          aspectRatio: 4 / 3,
                          child: Stack(
                            children: [
                              CachedNetworkImage(
                                width: .infinity,
                                height: .infinity,
                                fit: .cover,
                                imageUrl: images.firstOrNull?["image_url"],
                                placeholder: (context, url) =>
                                    Center(child: CircularProgressIndicator()),
                                errorWidget: (context, url, error) {
                                  return Column(
                                    children: [
                                      Icon(Icons.error),
                                      Text(error.toString()),
                                    ],
                                  );
                                },
                              ),

                              Positioned(
                                bottom: 0,
                                left: 0,
                                right: 0,
                                child: Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8),
                                    gradient: LinearGradient(
                                      begin: .topCenter,
                                      end: .bottomCenter,
                                      colors: [
                                        Colors.transparent,
                                        Colors.black.withValues(alpha: 0.5),
                                        Colors.black.withValues(alpha: 0.66),
                                      ],
                                    ),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(16),
                                    child: Row(
                                      mainAxisAlignment: .spaceBetween,
                                      children: [
                                        Column(
                                          crossAxisAlignment: .start,
                                          children: [
                                            Text(
                                              event["title"],
                                              style: theme.textTheme.titleSmall
                                                  ?.copyWith(
                                                    color: Colors.white,
                                                  ),
                                              textAlign: .start,
                                            ),
                                            Row(
                                              crossAxisAlignment: .center,
                                              spacing: 4,
                                              children: [
                                                Icon(
                                                  Icons.calendar_month,
                                                  size: 16,
                                                  color: Colors.white,
                                                ),
                                                Text(
                                                  (event["starts_at"] as String)
                                                      .toDisplayFormat(),
                                                  style: theme
                                                      .textTheme
                                                      .bodySmall
                                                      ?.copyWith(
                                                        color: Colors.white,
                                                      ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                        Text(
                                          isFree
                                              ? "Free"
                                              : "${event["price"]} DH",
                                          style: theme.textTheme.titleLarge
                                              ?.copyWith(
                                                color:
                                                    theme.colorScheme.onPrimary,
                                                fontWeight: .bold,
                                              ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),

                              Positioned.fill(
                                child: Material(
                                  color: Colors.transparent,
                                  child: InkWell(
                                    onTap: () {},
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                ),
                              ),
                              Positioned(
                                top: 12,
                                left: 12,
                                child: Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(999),
                                    color: theme.colorScheme.surface,
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8.0,
                                      vertical: 2,
                                    ),
                                    child: Text(
                                      event["categories"]["name"],
                                      style: theme.textTheme.labelSmall,
                                    ),
                                  ),
                                ),
                              ),
                              Positioned(
                                top: 12,
                                right: 12,
                                child: Material(
                                  borderRadius: BorderRadius.circular(999),
                                  color: theme.colorScheme.surface,
                                  child: InkWell(
                                    borderRadius: BorderRadius.circular(999),
                                    onTap: () {},
                                    child: Padding(
                                      padding: const EdgeInsets.all(8),
                                      child: Icon(
                                        Icons.bookmark_outline_sharp,
                                        size: 16,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
