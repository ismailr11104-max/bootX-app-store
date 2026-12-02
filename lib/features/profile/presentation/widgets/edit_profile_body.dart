import 'package:bootx_app/core/entity/user_entity.dart';
import 'package:bootx_app/core/wigets/custom_app_bar.dart';
import 'package:bootx_app/core/wigets/custom_button.dart';
import 'package:bootx_app/core/wigets/custom_text_from_field.dart';
import 'package:bootx_app/features/profile/presentation/controller/profile_bloc.dart';
import 'package:bootx_app/features/profile/presentation/controller/profile_event.dart';
import 'package:bootx_app/features/profile/presentation/controller/profile_state.dart';
import 'package:bootx_app/features/profile/presentation/widgets/choose_profile_photo_dialog.dart';
import 'package:bootx_app/features/profile/presentation/widgets/profile_header_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

class EditProfileBody extends StatefulWidget {
  const EditProfileBody({super.key, required this.userEntity});

  final UserEntity userEntity;

  @override
  State<EditProfileBody> createState() => _EditProfileBodyState();
}

class _EditProfileBodyState extends State<EditProfileBody> {
  late final TextEditingController _nameController;
  late final TextEditingController _emailController;
  late final TextEditingController _phoneController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.userEntity.name);
    _emailController = TextEditingController(text: widget.userEntity.email);
    _phoneController = TextEditingController(text: widget.userEntity.phone);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Edit Profile', showBackButton: true),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              ProfileHeaderWidget(
                name: widget.userEntity.name,
                isEditable: true,
                onCameraTap: _onCameraTap,
              ),
              SizedBox(height: 32),
              CustomTextFormField(
                controller: _nameController,
                labelText: 'Full Name',
              ),
              SizedBox(height: 16),
              CustomTextFormField(
                controller: _emailController,
                labelText: 'Email',
                readOnly: true,
              ),
              SizedBox(height: 16),
              CustomTextFormField(
                controller: _phoneController,
                labelText: 'Phone Number',
              ),
              SizedBox(height: 32),
              BlocBuilder<ProfileBloc, ProfileState>(
                builder: (context, state) {
                  return CustomButton(
                    text: 'Save Changes',
                    onPressed: () {
                      context.read<ProfileBloc>().add(
                        UpdateProfileEvent(
                          name: _nameController.text,
                          phone: _phoneController.text,
                        ),
                      );
                      Navigator.pop(context);
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _onCameraTap() async {
    final source = await showDialog<ImageSource>(
      context: context,
      builder: (_) => const ChooseProfilePhotoDialog(),
    );
    if (!mounted || source == null) return;
    context.read<ProfileBloc>().add(PickProfileImageEvent(source));
  }
}
