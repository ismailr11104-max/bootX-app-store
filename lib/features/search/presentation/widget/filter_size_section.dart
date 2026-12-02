import 'package:flutter/material.dart';

class FilterSizeSection extends StatelessWidget {
  final double? selectedSize;
  final ValueChanged<double?> onSizeSelected;

  const FilterSizeSection({
    super.key,
    required this.selectedSize,
    required this.onSizeSelected,
  });

  static const List<double> sizes = [40, 40.5, 41, 42, 43, 44, 45, 46];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Size',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: sizes.map((size) {
            return ChoiceChip(
              label: Text('EU $size'),
              selected: selectedSize == size,
              onSelected: (selected) {
                onSizeSelected(selected ? size : null);
              },
            );
          }).toList(),
        ),
      ],
    );
  }
}
