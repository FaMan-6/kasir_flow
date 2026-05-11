import 'package:flow_kasir/app/modules/checkout/views/widgets/cashier_Card.dart';
import 'package:flow_kasir/app/modules/checkout/views/widgets/order_list.dart';
import 'package:flow_kasir/app/modules/checkout/views/widgets/recipt_card.dart';
import 'package:flow_kasir/app/modules/checkout/views/widgets/title_checkout.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/checkout_controller.dart';

class CheckoutView extends GetView<CheckoutController> {
  const CheckoutView({super.key});
  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.cartC.carts.isEmpty) {
        // balik page setelah frame selesai
        Future.microtask(() {
          Get.back();
        });

        return const SizedBox();
      }
      return Scaffold(
        appBar: AppBar(
          title: Text(
            'Checkout',
            style: Theme.of(context).textTheme.headlineLarge,
          ),
        ),
        body: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          children: [
            SizedBox(height: 24),
            TitleCheckout(),
            SizedBox(height: 24),
            OrderList(),
            SizedBox(height: 24),
            CashierCard(),
            SizedBox(height: 24),
            ReciptCard(checkoutFunction: () => controller.checkout()),
            SizedBox(height: 24),
          ],
        ),
      );
    });
  }
}
