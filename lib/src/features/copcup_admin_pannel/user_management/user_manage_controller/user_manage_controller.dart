import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/utils/custom_snack_bar.dart';
import 'package:flutter_application_copcup/src/core/api_helper.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/user_management/model/all_users_model.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/user_management/model/incoming_request_model.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/user_management/user_manage_repository/user_manage_repository.dart';
import 'package:loader_overlay/loader_overlay.dart';

class UserManageController extends ChangeNotifier {
  final UserManageRepository userManageRepository = UserManageRepository();

  bool _isAllUserLoading = false;
  bool get isAllUsersLoading => _isAllUserLoading;

  List<AllUsersModel> _allUsersList = [];
  List<AllUsersModel> get allUsersList => _allUsersList;

  Future<void> getAllUsers() async {
    _isAllUserLoading = true;
    notifyListeners();
    try {
      List<AllUsersModel> fetchedUsers =
          await userManageRepository.getAllUsers();
      _allUsersList = fetchedUsers;
    } catch (error) {
      print("Error fetching all users: $error");
      _allUsersList = [];
    } finally {
      _isAllUserLoading = false;
      notifyListeners();
    }

    print(_allUsersList);
  }

  bool _isAllIncomingRequestLoading = false;
  bool get isAllIncomingRequestLoading => _isAllIncomingRequestLoading;

  List<IncomingRequestModel> _allIncomingRequest = [];
  List<IncomingRequestModel> get allIncomingRequest => _allIncomingRequest;

  Future<void> getAllIncomingRequest() async {
    _isAllIncomingRequestLoading = true;
    notifyListeners();
    try {
      List<IncomingRequestModel> fetchedUsers =
          await userManageRepository.getAllIncomingRequests();
      _allIncomingRequest = fetchedUsers;
    } catch (error) {
      print("Error fetching all users: $error");
      _allIncomingRequest = [];
    } finally {
      _isAllIncomingRequestLoading = false;
      notifyListeners();
    }

    print(_allIncomingRequest);
  }

  //! Delete Food Item
  Future<void> approveProfessionalrequests({
    required BuildContext context,
    required String id,
  }) async {
    context.loaderOverlay.show();

    final bool result =
        await userManageRepository.approveProfessionalrequests(id: id);

    context.loaderOverlay.hide();
    if (result) {
      showSnackbar(message: "Request Approved for professional");
      notifyListeners();
    } else {
      showSnackbar(message: "Something went wrong", isError: true);
    }
  }
}
