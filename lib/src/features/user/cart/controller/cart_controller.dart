import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/utils/custom_snack_bar.dart';
import 'package:flutter_application_copcup/src/features/user/cart/model/cart_model.dart';
import 'package:flutter_application_copcup/src/features/user/cart/repository/cart_repository.dart';
import 'package:flutter_application_copcup/src/models/food_item_model.dart';
import 'package:go_router/go_router.dart';
import 'package:loader_overlay/loader_overlay.dart';

class CartController with ChangeNotifier {
  final CartRepository _cartRepository = CartRepository();

  //! Add To Cart

  // Add a new item
  Future<void> addToCart({
    required BuildContext context,
    required int productId,
    required int quantity,
  }) async {
    try {
      context.loaderOverlay.show();
      final bool isAdded = await _cartRepository.addToCart(
          productId: productId, quantity: quantity);
      if (isAdded) {
        showSnackbar(message: "Add to Cart Successfully");
        context.pop();
      }
    } catch (e) {
      showSnackbar(message: e.toString(), isError: true);

      print('Error in addToCart: $e');
    } finally {
      context.loaderOverlay.hide();
    }
  }

  //! Get All Cart
  List<CartModel> _cartList = [];
  List<CartModel> get cartList => _cartList;

  List<CartItemModel> _cartItemList = [];
  List<CartItemModel> get cartItemList => _cartItemList;

  List<FoodItemModel> _cartFoodList = [];
  List<FoodItemModel> get cartFoodList => _cartFoodList;

  Future<void> getAllCarts({
    required BuildContext context,
  }) async {
    try {
      context.loaderOverlay.show();
      _cartList = await _cartRepository.getAllCarts();
      if (_cartList.isNotEmpty) {
        _cartItemList.clear();
        for (var cart in _cartList) {
          _cartItemList.addAll(cart.cartItems);
        }
      }
      notifyListeners();
    } catch (e) {
      showSnackbar(message: e.toString(), isError: true);

      print('Error in Fetching Cart Data: $e');
    } finally {
      context.loaderOverlay.hide();
    }
  }

  //! Remove From Cart

  Future<void> removeFromCart(
      {required int productId, required BuildContext context}) async {
    try {
      context.loaderOverlay.show();
      final isDeleted =
          await _cartRepository.removeFromCart(productId: productId);
      notifyListeners();
      if (isDeleted) {
        showSnackbar(message: "Removed From Cart Successfully");
      } else {
        showSnackbar(message: "Failed to Removed From Cart", isError: true);
      }
    } catch (e) {
      showSnackbar(message: e.toString(), isError: true);
      print('Error in remove from cart: $e');
    } finally {
      context.loaderOverlay.hide();
    }
  }
}
