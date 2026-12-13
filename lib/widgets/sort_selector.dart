import 'package:material_ui/material_ui.dart';

import '../models/sort_option.dart';

// Fila desplazable con una opción por cada criterio de orden del catálogo.
class SortSelector extends StatelessWidget {
  final SortOption selected;
  final ValueChanged<SortOption> onChanged;

  const SortSelector({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        children: [
          for (final SortOption option in SortOption.values)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: ChoiceChip(
                label: Text(option.label),
                selected: option == selected,
                onSelected: (_) => onChanged(option),
              ),
            ),
        ],
      ),
    );
  }
}
