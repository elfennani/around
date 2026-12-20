import 'package:around/l10n/app_localizations.dart';
import 'package:around/shared/models/basic_event.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';

import '../extensions/String+DateDisplayFormat.dart';

class EventCard extends StatelessWidget {
  const EventCard({
    super.key,
    required this.event,
    this.onTap,
    this.onSave,
    this.saved = false,
  });

  final BasicEvent event;
  final Function()? onTap;
  final Function()? onSave;
  final bool saved;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isFree = event.price == 0;
    final intl = AppLocalizations.of(context)!;

    return Material(
      color: theme.colorScheme.surfaceContainer,
      borderRadius: .circular(16),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: AspectRatio(
          aspectRatio: 4 / 3,
          child: Stack(
            children: [
              CachedNetworkImage(
                width: .infinity,
                height: .infinity,
                fit: .cover,
                imageUrl: event.thumbnail,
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
                        Expanded(
                          child: Column(
                            crossAxisAlignment: .stretch,
                            children: [
                              Text(
                                event.title,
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
                                    event.startsAt.toDisplayFormat(),
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        Text(
                          isFree ? intl.free : "${event.price} DH",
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
                      event.category,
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
                    onTap: onSave,
                    child: Padding(
                      padding: const EdgeInsets.all(8),
                      child: Opacity(
                        opacity: onSave == null ? 0.33 : 1,
                        child: Icon(
                          saved
                              ? Icons.bookmark_sharp
                              : Icons.bookmark_outline_sharp,
                          size: 16,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
