import 'package:flow_kasir/app/controllers/cart_controller.dart';
import 'package:flow_kasir/app/data/functions/store_data.dart';
import 'package:flow_kasir/app/data/services/transaction_services.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CheckoutController extends GetxController {
  final cartC = Get.find<CartController>();
  final transactionS = TransactionServices();

  @override
  void onInit() {
    super.onInit();
    ever(cartC.carts, (_) {
      if (cartC.carts.isEmpty) {
        Get.back();
      }
    });

    cartC.paymentMethod.value = 'Cash';
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  Future<void> checkout() async {
    if (cartC.servingCashier.value == null) {
      Get.snackbar(
        'Error',
        'Choose cashier first',
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 3),
      );
      return;
    }
    try {
      Get.dialog(
        const Center(child: CircularProgressIndicator()),
        barrierDismissible: false,
      );

      final storeId = await StoreData().getStoreId();

      await transactionS.saveTransaction(
        storeId: storeId,
        employeeId: cartC.servingCashier.value!.id,
        totalPrice: cartC.grandTotal,
        paymentMethod: cartC.paymentMethod.value,
        carts: cartC.carts,
      );

      Get.back(); // close loading

      /// OPTIONAL
      /// clear cart after success
      cartC.carts.clear();
      Get.back();
    } catch (e) {
      if (Get.isDialogOpen ?? false) {
        Get.back();
      }

      Get.snackbar(
        'Error',
        'Gagal menyimpan transaksi',
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 3),
      );
    }
  }
}
