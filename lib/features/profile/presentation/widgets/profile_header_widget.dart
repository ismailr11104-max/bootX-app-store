import 'package:bootx_app/core/utils/app_colors.dart';
import 'package:bootx_app/core/utils/app_text_styles.dart';
import 'package:flutter/material.dart';

class ProfileHeaderWidget extends StatelessWidget {
  final String name;
  final String imageUrl;

  const ProfileHeaderWidget({
    super.key,
    required this.name,
    this.imageUrl = 'assets/images/avatar.png',
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          radius: 42,
          backgroundColor: AppColors.lightBlue,
          backgroundImage: AssetImage(imageUrl),
        ),
        const SizedBox(height: 16),
        Text(
          name,
          style: AppTextStyles.medium20.copyWith(
            color: AppColors.textLightPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
