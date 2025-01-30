import 'dart:developer';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class CreateEventController with ChangeNotifier {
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

  TextEditingController _eventDateCtrl = TextEditingController();
  TextEditingController get eventDateCtrl => _eventDateCtrl;
  DateTime? selectedDate;
  Future<void> pickDate(BuildContext context) async {
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (pickedDate != null) {
      selectedDate = pickedDate;
      log('----${selectedDate}');
      _eventDateCtrl.text =
          "${selectedDate!.day}-${selectedDate!.month}-${selectedDate!.year}";
      notifyListeners();
    }
  }

  final TextEditingController _eventTimeCtrl = TextEditingController();
  TextEditingController get eventTimeCtrl => _eventTimeCtrl;

  TimeOfDay? selectedTime;

  Future<void> pickTime(BuildContext context) async {
    final pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (pickedTime != null) {
      selectedTime = pickedTime;
      log('----$selectedTime');
      _eventTimeCtrl.text = pickedTime.format(context); // Format the time
      notifyListeners();
    }
  }
}
