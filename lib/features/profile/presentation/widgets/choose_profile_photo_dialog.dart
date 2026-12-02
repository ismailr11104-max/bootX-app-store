import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ChooseProfilePhotoDialog extends StatelessWidget {
  const ChooseProfilePhotoDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return SimpleDialog(
      title: const Text('Choose Image Source'),
      children: [
        SimpleDialogOption(
          onPressed: () {
            Navigator.pop(context, ImageSource.camera);
          },
          child: const Row(
            children: [
              Icon(Icons.camera_alt),
              SizedBox(width: 8),
              Text('Camera'),
            ],
          ),
        ),
        SimpleDialogOption(
          onPressed: () {
            Navigator.pop(context, ImageSource.gallery);
          },
          child: const Row(
            children: [
              Icon(Icons.photo_library),
              SizedBox(width: 8),
              Text('Gallery'),
            ],
          ),
        ),
      ],
    );
  }
}
