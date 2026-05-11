import 'package:flow_kasir/app/controllers/cart_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flow_kasir/app/data/services/store_service.dart';

class ShowCashier {
  Future<void> showCashiers(CartController controller) async {
    final cashiers = await StoreService().getCashier();

    showDialog(
      context: Get.context!,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Pilih Kasir'),
          content: ListView.builder(
            shrinkWrap: true,
            itemCount: cashiers.length,
            itemBuilder: (BuildContext context, int index) {
              final cashier = cashiers[index];
              return ListTile(
                title: Text(cashier.name),
                onTap: () {
                  controller.servingCashier.value = cashier;
                  Navigator.of(context).pop();
                },
              );
            },
          ),
        );
      },
    );
  }
}
