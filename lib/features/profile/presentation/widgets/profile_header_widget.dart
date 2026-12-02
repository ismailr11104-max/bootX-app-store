import 'dart:io';

import 'package:bootx_app/core/services/shared_preferences/shared_pref_manger.dart';
import 'package:bootx_app/core/utils/app_colors.dart';
import 'package:bootx_app/core/utils/app_text_styles.dart';
import 'package:flutter/material.dart';

class ProfileHeaderWidget extends StatelessWidget {
  final String name;
  final String defaultAssetImage;
  final bool isEditable;
  final VoidCallback? onCameraTap;

  const ProfileHeaderWidget({
    super.key,
    required this.name,
    this.defaultAssetImage = 'assets/images/avatar.png',
    this.isEditable = false,
    this.onCameraTap,
  });

  @override
  Widget build(BuildContext context) {
    final savedImagePath = PrefManger.SharedPrefManger().getString(
      'profile_image',
    );
    final hasLocalImage =
        savedImagePath != null && File(savedImagePath).existsSync();

    return Column(
      children: [
        Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.bottomCenter,
          children: [
            CircleAvatar(
              radius: 42,
              backgroundColor: AppColors.lightBlue,
              backgroundImage: hasLocalImage
                  ? FileImage(File(savedImagePath)) as ImageProvider
                  : AssetImage(defaultAssetImage),
            ),
            if (isEditable)
              Positioned(
                bottom: -8,
                child: GestureDetector(
                  onTap: onCameraTap,
                  child: Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      color: const Color(0xFF5698F5),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 4,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.camera_alt_outlined,
                      color: Colors.white,
                      size: 16,
                    ),
                  ),
                ),
              ),
          ],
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
