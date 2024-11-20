// user_controller.dart
import 'package:flutter_application_copcup/src/features/user/auth/repository/user_repository.dart';
import 'package:flutter_application_copcup/src/models/user_model.dart';

class UserController {
  final UserRepository _userRepository = UserRepository();

  Future<void> submitUser(
      UserProfile usermodel, void Function(String) callback) async {
    final status = await _userRepository.postData(usermodel);
    callback(status);
  }

  Future<List<UserProfile>> fetchUsers() async {
    return await _userRepository.getData();
  }
}
