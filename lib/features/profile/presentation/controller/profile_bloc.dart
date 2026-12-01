import 'dart:io';

import 'package:bootx_app/core/services/shared_preferences/shared_pref_manger.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';

import '../../domain/usecase/get_profile_usecase.dart';
import '../../domain/usecase/update_profile_usecase.dart';
import 'profile_event.dart';
import 'profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final GetProfileUseCase getProfileUseCase;
  final UpdateProfileUseCase updateProfileUseCase;
  final PrefManger prefManger;
  final ImagePicker imagePicker = ImagePicker();
  static const String imageKey = 'image_path';

  ProfileBloc({
    required this.getProfileUseCase,
    required this.updateProfileUseCase,
    required this.prefManger,
  }) : super(ProfileInitial()) {
    on<LoadProfileEvent>(_onLoadProfile);
    on<UpdateProfileEvent>(_onUpdateProfile);
    on<PickProfileImageEvent>(_onPickProfileImage);
  }

  Future<void> _onLoadProfile(
    LoadProfileEvent event,
    Emitter<ProfileState> emit,
  ) async {
    emit(ProfileLoading());

    final result = await getProfileUseCase();

    String? imagePath = prefManger.getString(imageKey);

    if (imagePath != null && !await File(imagePath).exists()) {
      imagePath = null;
    }

    result.fold(
      (failure) => emit(ProfileError(failure.message)),
      (user) => emit(ProfileLoaded(user, imagePath: imagePath)),
    );
  }

  Future<void> _onUpdateProfile(
    UpdateProfileEvent event,
    Emitter<ProfileState> emit,
  ) async {
    emit(ProfileLoading());

    final result = await updateProfileUseCase(
      name: event.name,
      phone: event.phone,
    );

    result.fold(
      (failure) => emit(ProfileError(failure.message)),
      (updatedUser) => emit(
        ProfileLoaded(
          updatedUser,
          imagePath: prefManger.getString(imageKey),
          successMessage: 'Profile updated successfully',
        ),
      ),
    );
    await prefManger.setString('user_name', event.name);
  }

  Future<void> _onPickProfileImage(
    PickProfileImageEvent event,
    Emitter<ProfileState> emit,
  ) async {
    try {
      final image = await imagePicker.pickImage(
        source: event.source,
        imageQuality: 80,
      );

      if (image == null) return;

      final directory = await getApplicationDocumentsDirectory();

      final imagePath = '${directory.path}/profile_image.jpg';

      final savedImage = await File(image.path).copy(imagePath);

      await prefManger.setString(imageKey, savedImage.path);

      if (state is ProfileLoaded) {
        final currentState = state as ProfileLoaded;

        emit(ProfileLoaded(currentState.user, imagePath: savedImage.path));
      }
    } catch (e) {
      // Keep the current state.
    }
  }
}
