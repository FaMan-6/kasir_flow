import 'package:flow_kasir/app/controllers/cart_controller.dart';
import 'package:flow_kasir/app/modules/checkout/views/widgets/show_cashier.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CashierCard extends StatelessWidget {
  CashierCard({super.key});

  final cartC = Get.find<CartController>();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Container(
        padding: EdgeInsets.all(24),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: Theme.of(context).colorScheme.outline.withOpacity(0.5),
        ),
        child: Row(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Serving Cashier',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                SizedBox(height: 4),
                Text(
                  cartC.servingCashier.value == null
                      ? 'Choose cashier'
                      : cartC.servingCashier.value!.name,
                  style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
              ],
            ),
            Spacer(),
            GestureDetector(
              onTap: () => ShowCashier().showCashiers(cartC),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.onPrimary,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  'Switch',
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall!.copyWith(fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      );
    });

    // return Container(
    //   padding: EdgeInsets.all(24),
    //   decoration: BoxDecoration(
    //     borderRadius: BorderRadius.circular(24),
    //     color: Theme.of(context).colorScheme.outline.withOpacity(0.5),
    //   ),
    //   child: Column(
    //     crossAxisAlignment: CrossAxisAlignment.start,
    //     children: [
    //       Text(
    //         'Serving Cashier',
    //         style: Theme.of(
    //           context,
    //         ).textTheme.bodyMedium!.copyWith(fontWeight: FontWeight.w600),
    //       ),
    //       SizedBox(height: 12),
    //       TextFormField(
    //         decoration: InputDecoration(
    //           border: Theme.of(context).inputDecorationTheme.border,
    //           focusedBorder: Theme.of(
    //             context,
    //           ).inputDecorationTheme.focusedBorder,
    //           filled: true,
    //           fillColor: Colors.white,
    //           hintText: 'Choose serving cashier',
    //           suffixIcon: Icon(
    //             Icons.expand_more_outlined,
    //             color: Theme.of(context).colorScheme.outlineVariant,
    //           ),
    //         ),
    //         readOnly: true,
    //       ),
    //     ],
    //   ),
    // );
  }
}
