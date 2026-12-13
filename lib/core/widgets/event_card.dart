import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';

import '../extensions/String+DateDisplayFormat.dart';

class EventCard extends StatelessWidget {
  const EventCard({super.key, required this.event, this.onTap});

  final Map<String, dynamic> event;
  final Function()? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final isFree = event["price"] == 0;
    List<dynamic> images = event["event_images"];
    images.sort((a, b) => (a["order"] as int) - (b["order"] as int));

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
                  children: [Icon(Icons.error), Text(error.toString())],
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
                            style: theme.textTheme.titleSmall?.copyWith(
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
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      Text(
                        isFree ? "Free" : "${event["price"]} DH",
                        style: theme.textTheme.titleLarge?.copyWith(
                          color: theme.colorScheme.onPrimary,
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
                  onTap: onTap,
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
                    child: Icon(Icons.bookmark_outline_sharp, size: 16),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
