import 'package:flutter/foundation.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/layouts/model/manage_user_model.dart';

class ManageUserController with ChangeNotifier {
  void removeListIndex(List<ManageuserModel> usermanageList, index) {
    usermanageList.removeAt(index);
    notifyListeners();
  }
}
