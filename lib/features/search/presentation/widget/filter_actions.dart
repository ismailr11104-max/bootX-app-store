
import 'package:bootx_app/core/utils/app_colors.dart';
import 'package:bootx_app/core/utils/app_text_styles.dart';
import 'package:flutter/material.dart';

class FilterActions extends StatelessWidget {
  final VoidCallback onReset;

  const FilterActions({super.key, required this.onReset});

  @override
  Widget build(BuildContext context) {

    return Stack(
      alignment: Alignment.center,
      children: [
        Align(
          alignment: Alignment.center,
          child: Text(
            'Filters',
            style: AppTextStyles.medium24.copyWith(
              color: AppColors.textLightPrimary,
            ),
          ),
        ),
        Align(
          alignment: Alignment.centerRight,
          child: TextButton(
            onPressed: onReset,
            style: TextButton.styleFrom(
              padding: EdgeInsets.zero,
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: Text(
              'RESET',
              style: AppTextStyles.regular12.copyWith(
                color: AppColors.textLightSecondary,
                letterSpacing: 0.5,
              ),
            ),
          ),
        ),
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text(
          'Filters',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        TextButton(onPressed: onReset, child: const Text('RESET')),
      ],
    );
  }
}
