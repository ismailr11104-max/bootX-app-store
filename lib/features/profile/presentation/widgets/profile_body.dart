import 'package:bootx_app/core/entity/user_entity.dart';
import 'package:bootx_app/core/helper_functions/build_bar.dart';
import 'package:bootx_app/features/auth/presentation/page/sign_in_page.dart';
import 'package:bootx_app/features/profile/presentation/controller/profile_bloc.dart';
import 'package:bootx_app/features/profile/presentation/widgets/edit_profile_body.dart';
import 'package:bootx_app/features/profile/presentation/widgets/profile_header_widget.dart';
import 'package:bootx_app/features/profile/presentation/widgets/profile_menu_item_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProfileBody extends StatelessWidget {
  const ProfileBody({super.key, required this.user});

  final UserEntity user;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 16),
        ProfileHeaderWidget(name: user.name),
        const SizedBox(height: 36),
        ProfileMenuItemWidget(
          icon: Icons.person_outline,
          title: 'Profile',
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => BlocProvider.value(
                  value: context.read<ProfileBloc>(),
                  child: EditProfileBody(userEntity: user),
                ),
              ),
            );
          },
        ),
        ProfileMenuItemWidget(
          icon: Icons.local_shipping_outlined,
          title: 'Orders',
          onTap: () {},
        ),
        ProfileMenuItemWidget(
          icon: Icons.notifications_none_outlined,
          title: 'Notification Setting',
          onTap: () {},
        ),
        ProfileMenuItemWidget(
          icon: Icons.logout_outlined,
          title: 'Sign Out',
          onTap: () {
            Navigator.of(
              context,
            ).pushNamedAndRemoveUntil(SignInPage.signInRouts, (route) => false);
            ShowBar(
              context,
              'You have been successfully logged out of your account.',
            );
          },
        ),
      ],
    );
  }
}
