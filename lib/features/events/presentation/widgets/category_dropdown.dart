import 'package:around/core/extensions/String+Capitalize.dart';
import 'package:around/features/events/data/categories_provider.dart';
import 'package:around/shared/models/category.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class CategoryDropdown extends ConsumerWidget {
  const CategoryDropdown({super.key, this.onChange});

  final Function(Category)? onChange;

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
        if (value != null) {
          onChange?.call(
            categoriesState.requireValue.firstWhere((cat) => cat.slug == value),
          );
        }
      },
    );
  }
}
