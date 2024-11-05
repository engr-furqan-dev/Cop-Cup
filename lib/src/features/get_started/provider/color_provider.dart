import 'package:flutter/material.dart';

class RoleSelectionProvider with ChangeNotifier {
  String? _selectedRole;

  String? get selectedRole => _selectedRole;

  void selectRole(String role) {
    _selectedRole = role;
    notifyListeners();
  }
}
