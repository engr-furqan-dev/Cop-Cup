import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class SellerSettingProvider with ChangeNotifier {
  File? _imageFile;
  File? get imageFile => _imageFile;
  Future<void> pickImageFromGallery() async {
    try {
      final ImagePicker _picker = ImagePicker();
      final XFile? image = await _picker.pickImage(source: ImageSource.camera);
      notifyListeners();
      if (image != null) {
        _imageFile = File(image.path);
        log('image Path: ${_imageFile}');
        // return File(image.path);
      } else {
        // return null; // No image selected
      }
    } catch (e) {
      log('image picker error: $e');
    }
  }

  bool _settingSwitch = true;
  bool get settingSwitch => _settingSwitch;
  void settingSwitchToggle() {
    _settingSwitch = !_settingSwitch;
    notifyListeners();
  }
}
