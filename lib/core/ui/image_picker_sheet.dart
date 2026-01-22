import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

Future<void> showImagePickerSheet({
  required BuildContext context,
  required void Function(ImageSource source) onSelected,
}) async {
  await showModalBottomSheet(
    context: context,
    builder: (context) => SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            leading: const Icon(Icons.photo_camera),
            title: const Text('Camera'),
            onTap: () {
              Navigator.pop(context);
              onSelected(ImageSource.camera);
            },
          ),
          ListTile(
            leading: const Icon(Icons.photo_library),
            title: const Text('Gallery'),
            onTap: () {
              Navigator.pop(context);
              onSelected(ImageSource.gallery);
            },
          ),
        ],
      ),
    ),
  );
}
