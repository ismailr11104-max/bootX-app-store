import 'package:bootx_app/core/entity/user_entity.dart';
import 'package:bootx_app/core/utils/app_colors.dart';
import 'package:bootx_app/core/utils/app_text_styles.dart';
import 'package:bootx_app/core/wigets/custom_button.dart';
import 'package:bootx_app/core/wigets/custom_text_from_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../controller/profile_bloc.dart';
import '../controller/profile_event.dart';

class EditProfileBottomSheet extends StatefulWidget {
  final UserEntity user;

  const EditProfileBottomSheet({super.key, required this.user});

  @override
  State<EditProfileBottomSheet> createState() => _EditProfileBottomSheetState();
}

class _EditProfileBottomSheetState extends State<EditProfileBottomSheet> {
  late final TextEditingController _nameCtrl;
  late final TextEditingController _phoneCtrl;

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController(text: widget.user.name);
    _phoneCtrl = TextEditingController(text: widget.user.phone);
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _phoneCtrl.dispose();
    super.dispose();
  }

  void _onSave() {
    context.read<ProfileBloc>().add(
      UpdateProfileEvent(
        name: _nameCtrl.text.trim(),
        phone: _phoneCtrl.text.trim(),
      ),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.background,
      borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
      child: Padding(
        padding: EdgeInsets.only(
          left: 20,
          right: 20,
          top: 12,
          bottom: MediaQuery.of(context).viewInsets.bottom + 24,
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 45,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Edit Profile',
                style: AppTextStyles.medium18.copyWith(
                  color: AppColors.textLightPrimary,
                ),
              ),
              const SizedBox(height: 24),
              CustomTextFormField(
                labelText: 'Full Name',
                controller: _nameCtrl,
              ),
              const SizedBox(height: 16),
              CustomTextFormField(
                labelText: 'Phone Number',
                controller: _phoneCtrl,
                keyboardType: TextInputType.phone,
              ),
              const SizedBox(height: 28),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: CustomButton(onPressed: _onSave, text: 'Save Changes'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
