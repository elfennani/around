import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class DiscoverScreen extends StatefulWidget {
  const DiscoverScreen({super.key});

  @override
  State<DiscoverScreen> createState() => _DiscoverScreenState();
}

class _DiscoverScreenState extends State<DiscoverScreen> {
  final _future = Supabase.instance.client.from('events').select();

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
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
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
            Expanded(
              child: FutureBuilder(
                future: _future,
                builder: (context, snapshot) {
                  if (snapshot.hasError) {
                    return Center(
                      child: Text(
                        'Error loading instruments: ${snapshot.error}',
                      ),
                    );
                  } else if (!snapshot.hasData) {
                    return Center(child: CircularProgressIndicator());
                  }

                  final events = snapshot.data!;

                  return ListView.builder(
                    itemCount: events.length,
                    itemBuilder: (context, index) {
                      final event = events[index];

                      return ListTile(
                        title: Text(event["title"]),
                        onTap: () {},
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
