import 'package:flow_kasir/app/controllers/cart_controller.dart';
import 'package:flow_kasir/app/modules/checkout/views/widgets/checkout_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OrderList extends StatelessWidget {
  OrderList({super.key});

  @override
  final cartC = Get.find<CartController>();
  Widget build(BuildContext context) {
    return Obx(() {
      return ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: cartC.carts.length,
        itemBuilder: (context, index) {
          final singleData = cartC.carts[index];
          return CheckoutCard(model: singleData);
        },
      );
    });
  }
}
