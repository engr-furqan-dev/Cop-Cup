import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/utils/custom_snack_bar.dart';
import 'package:flutter_application_copcup/src/features/user/payment/repository/payment_repository.dart';
import 'package:flutter_application_copcup/src/routes/go_router.dart';
import 'package:go_router/go_router.dart';
import 'package:loader_overlay/loader_overlay.dart';

class PaymentController with ChangeNotifier {
  final PaymentRepository _paymentRepository = PaymentRepository();

  //! Make Payment
  String _url = '';
  String get url => _url;

  Future<void> makePayment({
    required BuildContext context,
    required int orderId,
    required String coupanCode,
  }) async {
    try {
      context.loaderOverlay.show();
      _url = await _paymentRepository.makePayment(
          orderId: orderId, coupanCode: coupanCode);

      notifyListeners();
      context.pushNamed(AppRoute.payementMethodPage);
      showSnackbar(message: url);
    } catch (e) {
      showSnackbar(message: e.toString(), isError: true);

      print('Error making payment: $e');
    } finally {
      context.loaderOverlay.hide();
    }
  }

  //! Payment Success
  Future<void> paymentSuccess({
    required BuildContext context,
    required String sessionId,
    required Function() onSuccess,
  }) async {
    try {
      context.loaderOverlay.show();
      final bool result =
          await _paymentRepository.paymentSuccess(sessionId: sessionId);
      if (result) {
        onSuccess();
      }
      notifyListeners();
    } catch (e) {
      showSnackbar(message: e.toString(), isError: true);

      print('Error in payment: $e');
    } finally {
      context.loaderOverlay.hide();
    }
  }
}
