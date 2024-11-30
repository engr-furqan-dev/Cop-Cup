import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/utils/custom_snack_bar.dart';
import 'package:flutter_application_copcup/src/features/seller/delivery_charges/model/delivery_charges_model.dart';
import 'package:flutter_application_copcup/src/features/seller/delivery_charges/repository/delivery_charges_repository.dart';
import 'package:loader_overlay/loader_overlay.dart';

class DeliveryChargesController with ChangeNotifier {
  final DeliveryChargesRepository _deliveryChargesRepository =
      DeliveryChargesRepository();

  //! Get DeliveryCharges
  List<DeliveryChargesModel> _deliveryChargesList = [];
  List<DeliveryChargesModel> get deliveryChargesList => _deliveryChargesList;

  Future<void> getDeliveryCharges({
    required BuildContext context,
  }) async {
    try {
      context.loaderOverlay.show();
      _deliveryChargesList =
          await _deliveryChargesRepository.getDeliveryCharges();

      notifyListeners();
    } catch (e) {
      showSnackbar(message: e.toString(), isError: true);

      print('Error in Fetching Delivery Charges: $e');
    } finally {
      context.loaderOverlay.hide();
    }
  }
}
