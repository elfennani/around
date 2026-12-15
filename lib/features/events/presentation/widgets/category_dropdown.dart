import 'package:material_ui/material_ui.dart';

class CategoryDropdown extends StatelessWidget {
  const CategoryDropdown({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: Load categories from database;

    return DropdownButtonFormField<String>(
      decoration: const InputDecoration(hintText: 'Select category'),
      items: const [
        DropdownMenuItem(value: 'sports', child: Text('Sports')),
        DropdownMenuItem(value: 'music', child: Text('Music')),
        DropdownMenuItem(value: 'other', child: Text('Other')),
      ],
      onChanged: (value) {
        // Handle selection
      },
    );
  }
}
