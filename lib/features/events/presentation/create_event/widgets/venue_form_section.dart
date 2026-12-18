import 'dart:async';

import 'package:around/features/events/application/models/venue_selection.dart';
import 'package:around/features/events/application/repositories/event_repository.dart';
import 'package:around/features/events/data/event_repository_provider.dart';
import 'package:around/features/events/presentation/create_event/widgets/city_dropdown.dart';
import 'package:around/features/events/presentation/widgets/venue_card.dart';
import 'package:around/shared/models/venue.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:map_location_picker/map_location_picker.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../../core/utils/get_static_map_url.dart';
import '../../../../../l10n/app_localizations.dart';
import '../../../../../shared/models/city.dart';
import 'form_section.dart';

final venuesProvider = AsyncNotifierProvider<VenuesNotifier, List<Venue>>(
  VenuesNotifier.new,
);

class VenuesNotifier extends AsyncNotifier<List<Venue>> {
  City? city;
  late EventRepository event;

  @override
  FutureOr<List<Venue>> build() async {
    event = ref.read(eventRepositoryProvider);
    return [];
  }

  Future<void> setCity(City city) async {
    this.city = city;
    state = AsyncValue.loading();
    // Note to self: `AsyncValue.guard` catches errors. Doing `AsyncValue.data` doesn't actually capture them.
    state = await AsyncValue.guard(() => event.getVenuesByCity(city));
  }
}

class VenueFormSection extends StatefulWidget {
  const VenueFormSection({
    super.key,
    required this.value,
    required this.onChange,
  });

  final VenueSelection value;
  final Function(VenueSelection) onChange;

  @override
  State<VenueFormSection> createState() => _VenueFormSectionState();
}

class _VenueFormSectionState extends State<VenueFormSection> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final value = widget.value;
    final intl = AppLocalizations.of(context)!;

    return FormSection(
      title: Text(intl.venue_form_section_title),
      description: Text(intl.venue_form_section_description),
      children: [
        Container(
          decoration: BoxDecoration(
            color: theme.colorScheme.surfaceContainer,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Padding(
            padding: const EdgeInsets.all(6.0),
            child: Row(
              spacing: 8,
              children: [
                Expanded(
                  child: Material(
                    color: theme.colorScheme.surface.withValues(
                      alpha: value is VenueSelectionExisting ? 1 : 0,
                    ),
                    borderRadius: BorderRadius.circular(6),
                    child: InkWell(
                      onTap: () => setState(() {
                        widget.onChange(VenueSelectionExisting());
                      }),
                      borderRadius: BorderRadius.circular(6),
                      splashColor: theme.colorScheme.onSurfaceVariant
                          .withValues(alpha: 0.05),
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Opacity(
                          opacity: value is VenueSelectionExisting ? 1 : 0.66,
                          child: Text(
                            intl.existing_venue_tab,
                            textAlign: .center,
                            style: theme.textTheme.labelMedium,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Material(
                    color: theme.colorScheme.surface.withValues(
                      alpha: value is VenueSelectionProposal ? 1 : 0,
                    ),
                    borderRadius: BorderRadius.circular(6),
                    child: InkWell(
                      onTap: () => setState(() {
                        widget.onChange(VenueSelectionProposal());
                      }),
                      borderRadius: BorderRadius.circular(6),
                      splashColor: theme.colorScheme.onSurfaceVariant
                          .withValues(alpha: 0.05),
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Opacity(
                          opacity: value is VenueSelectionProposal ? 1 : 0.66,
                          child: Row(
                            mainAxisAlignment: .center,
                            spacing: 8,
                            children: [
                              Icon(Icons.add, size: 16),
                              Text(
                                intl.propose_venue_tab,
                                textAlign: .center,
                                style: theme.textTheme.labelMedium,
                              ),
                            ],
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

        switch (value) {
          VenueSelectionProposal() => VenueProposingForm(
            value: value,
            onChange: (newValue) => setState(() {
              widget.onChange(newValue);
            }),
          ),
          VenueSelectionExisting() => VenueSelectExisting(
            value: value,
            onChange: (newValue) => setState(() {
              widget.onChange(newValue);
            }),
          ),
        },
      ],
    );
  }
}

class VenueProposingForm extends StatelessWidget {
  const VenueProposingForm({
    super.key,
    required this.value,
    required this.onChange,
  });

  final VenueSelectionProposal value;
  final Function(VenueSelectionProposal) onChange;

  Future<void> chooseLocation(BuildContext context) async {
    final picked = await showMapLocationPicker(
      context,
      config: value.longitude == null || value.latitude == null
          ? MapLocationPickerConfig(
              apiKey: dotenv.get('MAPS_API_KEY'),
              startWithCurrentLocation: true,
              onError: (e) => debugPrint('[MAP_ERROR] ${e.kind}: ${e.message}'),
            )
          : MapLocationPickerConfig(
              apiKey: dotenv.get('MAPS_API_KEY'),
              initialPosition: LatLng(value.latitude!, value.longitude!),
              onError: (e) => debugPrint('[MAP_ERROR] ${e.kind}: ${e.message}'),
            ),
    );

    if (picked == null) return; // The user backed out.

    onChange(
      value.copyWith(
        latitude: picked.latLng.latitude,
        longitude: picked.latLng.longitude,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final intl = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: .stretch,
      spacing: 16,
      children: [
        Column(
          crossAxisAlignment: .stretch,
          spacing: 8,
          children: [
            Text(
              intl.venue_name_label,
              style: theme.textTheme.labelLarge?.copyWith(height: 1),
            ),
            TextFormField(
              style: theme.textTheme.bodyMedium,
              controller: value.nameController,
              decoration: InputDecoration(
                hintText: intl.venue_name_placeholder,
              ),
            ),
          ],
        ),
        Column(
          crossAxisAlignment: .stretch,
          spacing: 8,
          children: [
            Text(
              intl.address_label,
              style: theme.textTheme.labelLarge?.copyWith(height: 1),
            ),
            TextFormField(
              style: theme.textTheme.bodyMedium,
              controller: value.addressController,
              decoration: InputDecoration(
                hintText: intl.venue_address_placeholder,
              ),
            ),
          ],
        ),

        Column(
          crossAxisAlignment: .stretch,
          spacing: 8,
          children: [
            Text(
              intl.city_label,
              style: theme.textTheme.labelLarge?.copyWith(height: 1),
            ),
            CityDropdown(
              onChange: (city) => onChange(value.copyWith(city: city)),
            ),
          ],
        ),

        Column(
          crossAxisAlignment: .stretch,
          spacing: 8,
          children: [
            Text(
              intl.location,
              style: theme.textTheme.labelLarge?.copyWith(height: 1),
            ),
            AspectRatio(
              aspectRatio: 2,
              child: Container(
                decoration: BoxDecoration(
                  border: BoxBorder.all(color: theme.colorScheme.outline),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: InkWell(
                  onTap: () => chooseLocation(context),
                  borderRadius: BorderRadius.circular(8),
                  child: (value.latitude != null && value.longitude != null)
                      ? ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.network(
                            getStaticMapUrl(value.latitude!, value.longitude!),
                          ),
                        )
                      : Column(
                          crossAxisAlignment: .center,
                          mainAxisAlignment: .center,
                          spacing: 8,
                          children: [
                            Icon(
                              Icons.location_pin,
                              color: theme.colorScheme.onSurface,
                            ),
                            Text(
                              intl.choose_location,
                              style: theme.textTheme.labelMedium?.copyWith(
                                color: theme.colorScheme.onSurface,
                              ),
                            ),
                          ],
                        ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class VenueSelectExisting extends ConsumerWidget {
  const VenueSelectExisting({
    super.key,
    required this.value,
    required this.onChange,
  });

  final VenueSelectionExisting value;
  final Function(VenueSelectionExisting) onChange;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final venuesState = ref.watch(venuesProvider);
    final intl = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: .stretch,
      spacing: 16,
      children: [
        Column(
          crossAxisAlignment: .stretch,
          spacing: 8,
          children: [
            Text(
              intl.city_label,
              style: theme.textTheme.labelLarge?.copyWith(height: 1),
            ),
            CityDropdown(
              onChange: (city) {
                ref.read(venuesProvider.notifier).setCity(city);
                onChange(VenueSelectionExisting());
              },
            ),
          ],
        ),
        Column(
          crossAxisAlignment: .stretch,
          spacing: 8,
          children: [
            Text(
              intl.venue_form_section_title,
              style: theme.textTheme.labelLarge?.copyWith(height: 1),
            ),
            DropdownButtonFormField<int>(
              decoration: InputDecoration(
                hintText: venuesState.isLoading
                    ? intl.loading
                    : intl.select_venue_placeholder,
              ),
              style: theme.textTheme.bodyMedium,
              initialValue: value.venue?.id,
              enabled:
                  venuesState.hasValue &&
                  venuesState.requireValue.isNotEmpty &&
                  !venuesState.isLoading &&
                  !venuesState.hasError,
              items: venuesState.value
                  ?.map(
                    (venue) => DropdownMenuItem(
                      value: venue.id,
                      child: Text(venue.name),
                    ),
                  )
                  .toList(),
              onChanged: (value) {
                if (value != null) {
                  final venue = venuesState.requireValue.firstWhere(
                    (venue) => venue.id == value,
                  );
                  onChange(VenueSelectionExisting(venue: venue));
                }
              },
            ),
          ],
        ),

        if (value.venue != null) VenueCard(venue: value.venue!),
      ],
    );
  }
}
