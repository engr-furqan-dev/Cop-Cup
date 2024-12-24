import 'dart:developer';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/support/layouts/desktop_support_page.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/model/admin_chat_user_model.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/model/chat_message_model.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';

class AdminDashboardController with ChangeNotifier {
  int _currentIndex = 0;

  int get currentIndex => _currentIndex;

  void setCurrentIndex(int index) {
    _currentIndex = index;
    notifyListeners();
  }

  List<AdminChatUserModel> _filteredList = [];

  List<AdminChatUserModel> get filteredList => _filteredList;
  void initialFunctionCall() {
    _filteredList = userChatlist;
    notifyListeners();
  }

  // Method to search users by name
  void searchUser(String query) {
    List<AdminChatUserModel> result = [];
    result = userChatlist
        .where(
          (user) => user.name.toLowerCase().contains(query.toLowerCase()),
        )
        .toList();

    _filteredList = result;
    notifyListeners();
  }

  bool _showDrawerWidget = false;
  bool get showDrawerWidget => _showDrawerWidget;
  void updateDrawerWidget() {
    _showDrawerWidget = !_showDrawerWidget;
    notifyListeners();
  }

  bool _tabletProfileShow = false;
  bool get tabletProfileShow => _tabletProfileShow;
  void tabletShowProfileFun() {
    _tabletProfileShow = !_tabletProfileShow;
    notifyListeners();
  }

  void tabletShowProfileFalse() {
    _tabletProfileShow = false;
    notifyListeners();
  }

  String _getChatUserImage = AppImages.sellerUser;
  String get getChatUserImage => _getChatUserImage;
  void imageGetFun(String image) {
    _getChatUserImage = image;
    notifyListeners();
  }

  File? _image;

  File? get image => _image;
  String imagePath = '';

  final ImagePicker _picker = ImagePicker();

  // Function to pick an image from the gallery
  Future<void> pickImage() async {
    final XFile? pickedFile =
        await _picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      if (kIsWeb) {
        // For Web: Store the image as bytes (Uint8List)
        log('${pickedFile.path}');
        imagePath = await pickedFile.readAsString();
      } else {
        // For Mobile: Store the image as a file
        _image = File(pickedFile.path);
      }
      notifyListeners(); // Update the UI
    }
  }

  bool _switchToggle = false;
  bool get switchToggle => _switchToggle;
  void switchValueaUpdate() {
    _switchToggle = !_switchToggle;
    notifyListeners();
  }

  List<ChatMessage> _messages = [];

  List<ChatMessage> get messages => _messages;
  String getTimeString() {
    final now = DateTime.now();
    final formattedTime = DateFormat.jm().format(now);
    return formattedTime;
  }

  void chatUpdate(String messageText) {
    final currentTime = getTimeString();
    if (messageText.isNotEmpty) {
      final chatMessage = ChatMessage(
        message: messageText,
        time: currentTime,
        dateTime: DateTime.now(),
      );
      _messages.add(chatMessage);
      notifyListeners();
    }
  }
}
