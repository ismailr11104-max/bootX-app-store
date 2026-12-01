import 'package:equatable/equatable.dart';
import 'package:image_picker/image_picker.dart';

abstract class ProfileEvent extends Equatable {
  const ProfileEvent();

  @override
  List<Object?> get props => [];
}

class LoadProfileEvent extends ProfileEvent {}

class UpdateProfileEvent extends ProfileEvent {
  final String name;
  final String phone;
  final String? imagePath;

  const UpdateProfileEvent({
    required this.name,
    required this.phone,
    this.imagePath,
  });

  @override
  List<Object?> get props => [name, phone, imagePath];
}

class PickProfileImageEvent extends ProfileEvent {
  final ImageSource source;

  const PickProfileImageEvent(this.source);

  @override
  List<Object?> get props => [source];
}
