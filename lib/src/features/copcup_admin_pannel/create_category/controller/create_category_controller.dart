import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart';

class CreateCategoryController with ChangeNotifier {
  Uint8List? _image;
  Uint8List? get image => _image;

  Future<void> pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      if (kIsWeb) {
        // For web, use pickedFile.readAsBytes() directly
        _image = await pickedFile.readAsBytes();
      } else {
        // For mobile, use File to get bytes
        File imageFile = File(pickedFile.path);
        _image = await imageFile.readAsBytes(); // Convert to Uint8List
      }
      notifyListeners();
    }
  }
}
