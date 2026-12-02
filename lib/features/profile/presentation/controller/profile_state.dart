import 'package:bootx_app/core/entity/user_entity.dart';
import 'package:equatable/equatable.dart';

abstract class ProfileState extends Equatable {
  const ProfileState();

  @override
  List<Object?> get props => [];
}

class ProfileInitial extends ProfileState {}

class ProfileLoading extends ProfileState {}

class ProfileLoaded extends ProfileState {
  final UserEntity user;
  final String? imagePath;
  final String? successMessage;

  const ProfileLoaded(this.user, {this.imagePath, this.successMessage});

  @override
  List<Object?> get props => [user, imagePath, successMessage];
}

class ProfileError extends ProfileState {
  final String message;

  const ProfileError(this.message);

  @override
  List<Object?> get props => [message];
}
