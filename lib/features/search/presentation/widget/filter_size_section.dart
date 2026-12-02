import 'package:bootx_app/core/utils/app_colors.dart';
import 'package:bootx_app/core/utils/app_text_styles.dart';
import 'package:flutter/material.dart';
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
        Text(
          'Size',
          style: AppTextStyles.medium18.copyWith(
            color: AppColors.textLightPrimary,
          ),
        ),
        const SizedBox(height: 14),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          clipBehavior: Clip.none,
          child: Row(
            children: sizes.map((size) {
              final isSelected = selectedSize == size;
              return Padding(
                padding: const EdgeInsets.only(right: 12),
                child: ChoiceChip(
                  label: Text(
                    'EU $size',
                    style: AppTextStyles.regular14.copyWith(
                      color: isSelected
                          ? Colors.white
                          : AppColors.textLightSecondary,
                      fontWeight: isSelected
                          ? FontWeight.w500
                          : FontWeight.w400,
                    ),
                  ),
                  selected: isSelected,
                  showCheckmark: false,
                  selectedColor: AppColors.primary,
                  backgroundColor: const Color(0xFFE9ECEF),
                  side: BorderSide.none,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 10,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  onSelected: (selected) {
                    onSizeSelected(selected ? size : null);
                  },
                ),
              );
            }).toList(),
          ),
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
