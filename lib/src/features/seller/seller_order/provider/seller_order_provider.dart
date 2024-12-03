import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/utils/custom_snack_bar.dart';
import 'package:flutter_application_copcup/src/features/get_started/pages/choose_language_page.dart';
import 'package:flutter_application_copcup/src/features/seller/seller_order/model/order_model.dart';
import 'package:flutter_application_copcup/src/features/seller/seller_order/repository/order_repository.dart';
import 'package:go_router/go_router.dart';
import 'package:loader_overlay/loader_overlay.dart';

class SellerOrderProvider with ChangeNotifier {
  final OrderRepository _orderRepository = OrderRepository();

  int _orderIndexs = 0;
  int get orderIndexs => _orderIndexs;
  void changeOrderIndexs(index) {
    _orderIndexs = index;
    notifyListeners();
  }

  //! Get All Orders
  List<OrderModel> _allOrders = [];
  List<OrderModel> get allOrders => _allOrders;
  bool _isAllOrdersLoading = false;
  bool get isAllOrdersLoading => _isAllOrdersLoading;

  Future<void> getAllOrders({
    required BuildContext context,
  }) async {
    try {
      _isAllOrdersLoading = true;
      notifyListeners();
      final result = await _orderRepository.getAllOrders();
      print("order is $_allOrders");
      if (result != []) {
        _allOrders = result;
      }
    } catch (e) {
      showSnackbar(message: e.toString(), isError: true);
      print('Error in Fetching Cart Data: $e');
    } finally {
      _isAllOrdersLoading = false;
      notifyListeners();
    }
  }

  //! Confirm Order
  Future<void> confirmOrder({
    required BuildContext context,
    required int orderId,
    required String token,
  }) async {
    try {
      context.loaderOverlay.show();
      notifyListeners();
      final result =
          await _orderRepository.confirmOrder(orderId: orderId, token: token);

      if (result) {
        showSnackbar(message: "order confirmed");
        Navigator.pop(context);
      }
    } catch (e) {
      showSnackbar(message: e.toString(), isError: true);
      print('Error in Confirm Order: $e');
    } finally {
      context.loaderOverlay.hide();
      notifyListeners();
    }
  }

  //! Decline Order
  Future<void> declineOrder({
    required BuildContext context,
    required int orderId,
  }) async {
    try {
      context.loaderOverlay.show();
      notifyListeners();
      final result = await _orderRepository.declineOrder(orderId: orderId);

      if (result) {
        showSnackbar(message: "Order Declined");
        Navigator.pop(context);
      }
    } catch (e) {
      showSnackbar(message: e.toString(), isError: true);
      print('Error in Confirm Order: $e');
    } finally {
      context.loaderOverlay.hide();
      notifyListeners();
    }
  }

  //! Order Ready
  Future<void> orderReady({
    required BuildContext context,
    required int orderId,
  }) async {
    try {
      context.loaderOverlay.show();
      notifyListeners();
      final result = await _orderRepository.orderReady(orderId: orderId);

      if (result) {
        showSnackbar(message: "Order Ready");
        Navigator.pop(context);
      }
    } catch (e) {
      showSnackbar(message: e.toString(), isError: true);
      print('Error in Order Ready: $e');
    } finally {
      context.loaderOverlay.hide();
      notifyListeners();
    }
  }

  //! Order Ready
  Future<void> orderLimit({
    required BuildContext context,
    required int orderLimit,
    required int eventId,
  }) async {
    try {
      context.loaderOverlay.show();
      notifyListeners();
      final result = await _orderRepository.orderLimit(
          eventId: eventId, orderLimit: orderLimit);
      print("result is $result");
      if (result) {
        showSnackbar(message: "Order Limit set successfully");
        context.pop();
      } else {}
    } catch (e) {
      showSnackbar(message: e.toString(), isError: true);
      print('Error in Order Ready: $e');
    } finally {
      context.loaderOverlay.hide();
      notifyListeners();
    }
  }

  //!
  bool _acceptOrder = false;
  bool get acceptOrder => _acceptOrder;
  void acceptOrdertrue(boolValue) {
    _acceptOrder = boolValue;
    notifyListeners();
  }

  bool _finishOrder = false;
  bool get finishOrder => _finishOrder;
  void finishOrderTrue(boolValue) {
    _finishOrder = boolValue;
    notifyListeners();
  }
}
