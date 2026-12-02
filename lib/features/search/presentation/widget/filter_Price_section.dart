import 'package:flutter/material.dart';

class FilterPriceSection extends StatelessWidget {
  final RangeValues priceRange;
  final ValueChanged<RangeValues> onPriceChanged;

  const FilterPriceSection({
    super.key,
    required this.priceRange,
    required this.onPriceChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Price',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        RangeSlider(
          values: priceRange,
          min: 16,
          max: 350,
          divisions: 334,
          labels: RangeLabels(
            '\$${priceRange.start.round()}',
            '\$${priceRange.end.round()}',
          ),
          onChanged: onPriceChanged,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('\$${priceRange.start.round()}'),
            Text('\$${priceRange.end.round()}'),
          ],
        ),
      ],
    );
  }
}
