import 'package:flow_kasir/app/controllers/cart_controller.dart';
import 'package:flow_kasir/app/data/functions/formatter.dart';
import 'package:flow_kasir/app/modules/checkout/views/widgets/payment_method.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ReciptCard extends StatelessWidget {
  final Function() checkoutFunction;
  ReciptCard({super.key, required this.checkoutFunction});

  final cartC = Get.find<CartController>();
  final customFormatter = CustomFormatter();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Card(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Payment Summary',
                style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                  fontWeight: FontWeight.w900,
                  fontSize: 20,
                ),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Total', style: Theme.of(context).textTheme.bodyMedium),
                  Text(
                    'Rp ${customFormatter.formatRupiahCurrency(cartC.totalPrice)}',
                    style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Serivce Change (5%)',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  Text(
                    'Rp ${customFormatter.formatRupiahCurrency(cartC.serviceChargePrice)}',
                    style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Tax (11%)',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  Text(
                    'Rp ${customFormatter.formatRupiahCurrency(cartC.taxPrice)}',
                    style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12),
              Container(
                color: Colors.grey[300],
                height: 1,
                width: double.infinity,
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    'Total Amount:',
                    style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    'Rp ${customFormatter.formatRupiahCurrency(cartC.grandTotal)}',
                    style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                      fontWeight: FontWeight.bold,
                      fontSize: 25,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              PaymentMethodWidget(),
              const SizedBox(height: 24),
              GestureDetector(
                onTap: checkoutFunction,
                child: Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(vertical: 16),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Theme.of(context).colorScheme.primary,
                        Theme.of(context).colorScheme.primaryContainer,
                      ],
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                    ),

                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.verified_outlined,
                        color: Theme.of(context).colorScheme.onPrimary,
                      ),
                      SizedBox(width: 8),
                      Text(
                        'Complete Payment',
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.onPrimary,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}
