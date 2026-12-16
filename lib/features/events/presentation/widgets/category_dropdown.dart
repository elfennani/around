import 'package:around/features/events/data/categories_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/extensions/String+Capitalize.dart';

class CategoryDropdown extends ConsumerWidget {
  const CategoryDropdown({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categoriesState = ref.watch(categoriesProvider);
    final theme = Theme.of(context);

    return DropdownButtonFormField<String>(
      decoration: const InputDecoration(hintText: 'Select category'),
      style: theme.textTheme.bodyMedium,
      enabled: categoriesState.hasValue,
      items: categoriesState.value
          ?.map(
            (category) => DropdownMenuItem(
              value: category.slug,
              child: Text(category.name.capitalize()),
            ),
          )
          .toList(),
      onChanged: (value) {
        // Handle selection
      },
    );
  }
}
