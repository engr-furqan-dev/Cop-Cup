import 'package:flutter_application_copcup/src/features/responsible/responsible_auth/responsible_auth_repository/responsible_auth_repository.dart';
import 'package:flutter_application_copcup/src/features/user/auth/repository/auth_repository.dart';
import 'package:flutter_application_copcup/src/models/responsible_model.dart';
import 'package:flutter_application_copcup/src/models/user_model.dart';

class AccountController {
  final AuthRepositary userRepository;
  final ResponsibleRepository responsibleRepository;

  AccountController({
    required this.userRepository,
    required this.responsibleRepository,
  });

  Future<String> switchToProfessional(UserProfile user, String pinInput,
      ResponsibleModel professionalInfo) async {
    try {
      if (user.pin == pinInput && user.pinExpiresAt != null) {
        DateTime pinExpiryTime = DateTime.parse(user.pinExpiresAt!);
        if (DateTime.now().isBefore(pinExpiryTime)) {
          user.role;

          await userRepository.updateUserProfile(user);

          // professionalInfo.userid = user.id;
          await responsibleRepository.addProfessionalInfo(professionalInfo);

          return 'Successfully switched to professional account.';
        } else {
          return 'PIN has expired. Please request a new PIN.';
        }
      } else {
        return 'Invalid PIN. Please try again.';
      }
    } catch (e) {
      return 'Error: ${e.toString()}';
    }
  }
}
