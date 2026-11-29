import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecase/get_profile_usecase.dart';
import '../../domain/usecase/update_profile_usecase.dart';
import 'profile_event.dart';
import 'profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final GetProfileUseCase getProfileUseCase;
  final UpdateProfileUseCase updateProfileUseCase;

  ProfileBloc({
    required this.getProfileUseCase,
    required this.updateProfileUseCase,
  }) : super(ProfileInitial()) {
    on<LoadProfileEvent>(_onLoadProfile);
    on<UpdateProfileEvent>(_onUpdateProfile);
  }

  Future<void> _onLoadProfile(
    LoadProfileEvent event,
    Emitter<ProfileState> emit,
  ) async {
    emit(ProfileLoading());
    final result = await getProfileUseCase();

    result.fold(
      (failure) {
        emit(ProfileError(failure.message));
      },
      (user) {
        emit(ProfileLoaded(user));
      },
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
      (failure) {
        emit(ProfileError(failure.message));
      },
      (updatedUser) {
        emit(ProfileLoaded(updatedUser, successMessage: 'Profile updated'));
      },
    );
  }
}
