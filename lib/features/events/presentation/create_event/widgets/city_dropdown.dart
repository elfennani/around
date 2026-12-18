import 'package:around/core/extensions/String+Capitalize.dart';
import 'package:around/features/events/data/cities_provider.dart';
import 'package:around/shared/models/city.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../l10n/app_localizations.dart';

class CityDropdown extends ConsumerWidget {
  const CityDropdown({super.key, this.onChange});

  final Function(City)? onChange;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final citiesState = ref.watch(citiesProvider);
    final theme = Theme.of(context);
    final intl = AppLocalizations.of(context)!;

    return DropdownButtonFormField<String>(
      decoration: InputDecoration(hintText: intl.city_dropdown_placeholder),
      style: theme.textTheme.bodyMedium,
      enabled: citiesState.hasValue,
      items: citiesState.value
          ?.map(
            (city) => DropdownMenuItem(
              value: city.id,
              child: Text(city.name.capitalize()),
            ),
          )
          .toList(),
      onChanged: (value) {
        if (value != null) {
          onChange?.call(
            citiesState.requireValue.firstWhere((city) => city.id == value),
          );
        }
      },
    );
  }
}
