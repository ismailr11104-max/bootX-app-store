import 'package:bootx_app/core/utils/app_colors.dart';
import 'package:bootx_app/core/utils/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_core/theme.dart';
import 'package:syncfusion_flutter_sliders/sliders.dart';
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
        Text(
          'Price',
          style: AppTextStyles.medium18.copyWith(
            color: AppColors.textLightPrimary,
          ),
        ),
        const SizedBox(height: 8),
        SfRangeSliderTheme(
          data: SfRangeSliderThemeData(
            activeTrackColor: AppColors.primary,
            inactiveTrackColor: const Color(0xFFE9ECEF),
            activeTrackHeight: 4.0,
            inactiveTrackHeight: 4.0,
            thumbColor: Colors.white,
            thumbStrokeColor: AppColors.primary,
            thumbStrokeWidth: 2.5,
            thumbRadius: 10,
            overlayColor: AppColors.primary.withOpacity(0.15),
          ),
          child: SfRangeSlider(
            min: 16.0,
            max: 350.0,
            values: SfRangeValues(priceRange.start, priceRange.end),
            onChanged: (SfRangeValues values) {
              onPriceChanged(RangeValues(values.start, values.end));
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '\$${priceRange.start.round()}',
                style: AppTextStyles.medium14.copyWith(
                  color: AppColors.textLightSecondary,
                ),
              ),
              Text(
                '\$${priceRange.end.round()}',
                style: AppTextStyles.medium14.copyWith(
                  color: AppColors.textLightSecondary,
                ),
              ),
            ],
          ),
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
