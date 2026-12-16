import 'package:around/core/utils/get_static_map_url.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../shared/models/venue.dart';

class VenueCard extends StatelessWidget {
  const VenueCard({super.key, required this.venue});

  final Venue venue;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: .start,
        spacing: 16,
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: theme.colorScheme.surfaceContainer,
              border: BoxBorder.all(color: theme.colorScheme.outline)
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: venue.image != null
                  ? CachedNetworkImage(imageUrl: venue.image!, fit: .cover)
                  : CachedNetworkImage(
                      imageUrl: getStaticMapUrl(
                        venue.coordinates.$1,
                        venue.coordinates.$2,
                        width: 256,
                        height: 256,
                      ),
                    ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: Column(
                crossAxisAlignment: .stretch,
                children: [
                  Text(venue.name, style: theme.textTheme.titleMedium),
                  Text(venue.address),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
