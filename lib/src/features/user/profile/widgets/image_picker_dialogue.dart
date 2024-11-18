import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class ImageSourceActionSheet extends StatelessWidget {
  final Function(ImageSource source) onImageSourceSelected;

  const ImageSourceActionSheet({Key? key, required this.onImageSourceSelected})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Wrap(
        children: <Widget>[
          ListTile(
            leading: const Icon(Icons.photo_library, color: Colors.black),
            title: Text(
              'Gallery',
              style: TextStyle(color: Colors.black),
            ),
            onTap: () {
              Navigator.of(context).pop();
              onImageSourceSelected(ImageSource.gallery);
            },
          ),
          ListTile(
            leading: const Icon(Icons.camera_alt, color: Colors.black),
            title: Text(
              'Camera',
              style: TextStyle(color: Colors.black),
            ),
            onTap: () {
              Navigator.of(context).pop();
              onImageSourceSelected(ImageSource.camera);
            },
          ),
        ],
      ),
    );
  }
}
