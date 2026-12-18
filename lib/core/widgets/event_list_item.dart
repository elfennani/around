import 'package:around/l10n/app_localizations.dart';
import 'package:around/shared/models/basic_event.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';

import '../extensions/String+DateDisplayFormat.dart';

class EventListItem extends StatelessWidget {
  const EventListItem({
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

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: IntrinsicHeight(
          child: Row(
            spacing: 8,
            children: [
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: .circular(8),
                    child: Material(
                      color: theme.colorScheme.surfaceContainer,
                      child: CachedNetworkImage(
                        width: 96,
                        height: 96,
                        fit: .cover,
                        imageUrl: event.thumbnail,
                        errorWidget: (context, url, error) {
                          return Column(
                            children: [Icon(Icons.error), Text(error.toString())],
                          );
                        },
                      ),
                    ),
                  ),
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Material(
                      borderRadius: BorderRadius.circular(999),
                      color: theme.colorScheme.surface.withValues(alpha: 0.75),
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

              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  child: Column(
                    crossAxisAlignment: .stretch,
                    children: [
                      Opacity(
                        opacity: 0.66,
                        child: Text(
                          event.category,
                          style: theme.textTheme.labelSmall,
                        ),
                      ),
                      Text(
                        event.title,
                        style: theme.textTheme.titleSmall?.copyWith(),
                        textAlign: .start,
                      ),
                      Text(
                        event.startsAt.toDisplayFormat(),
                        style: theme.textTheme.bodySmall?.copyWith(),
                      ),
                      Spacer(),
                      Text(
                        isFree ? intl.free : "${event.price} DH",
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: theme.colorScheme.primary,
                          fontWeight: .bold,
                        ),
                      ),
                    ],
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
