import 'package:bootx_app/core/utils/app_colors.dart';
import 'package:bootx_app/core/utils/app_text_styles.dart';
import 'package:flutter/material.dart';

class ProfileMenuItemWidget extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;
  final bool showDivider;

  const ProfileMenuItemWidget({
    super.key,
    required this.icon,
    required this.title,
    required this.onTap,
    this.showDivider = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 8,
            vertical: 2,
          ),
          leading: Icon(icon, color: AppColors.textLightSecondary, size: 22),
          title: Text(
            title,
            style: AppTextStyles.medium14.copyWith(
              color: AppColors.textLightSecondary,
            ),
          ),
          trailing: const Icon(
            Icons.chevron_right,
            color: AppColors.textLightSecondary,
            size: 20,
          ),
          onTap: onTap,
        ),
        if (showDivider)
          Divider(height: 1, thickness: 0.6, color: Colors.grey.shade200),
      ],
    );
  }
}
