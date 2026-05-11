import 'package:flow_kasir/app/controllers/cart_controller.dart';
import 'package:flow_kasir/app/data/functions/formatter.dart';
import 'package:flow_kasir/app/data/models/cart_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CheckoutCard extends StatelessWidget {
  final CartModel model;
  CheckoutCard({super.key, required this.model});

  @override
  final cartC = Get.find<CartController>();
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Container(
              height: 64,
              width: 64,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.outline,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Center(child: const Icon(Icons.image_outlined)),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Obx(() {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          model.product.name,
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                        const Spacer(),
                        GestureDetector(
                          onTap: () =>
                              cartC.removeItemWithConfirmation(model.product),
                          child: Icon(Icons.delete, color: Colors.red),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      model.product.category.name,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 4),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Theme.of(
                          context,
                        ).colorScheme.outline.withOpacity(0.5),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: '${model.quantity}',
                              style: Theme.of(context).textTheme.labelMedium,
                            ),
                            TextSpan(
                              text: ' x ',
                              style: Theme.of(context).textTheme.labelMedium,
                            ),
                            TextSpan(
                              text:
                                  'Rp ${CustomFormatter().formatRupiahCurrency(model.product.price)}',
                              style: Theme.of(context).textTheme.labelMedium,
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        SizedBox(
                          width: 110,
                          child: Text(
                            'Rp ${CustomFormatter().formatRupiahCurrency(model.product.price * model.quantity.value)}',
                            style: TextStyle(
                              color: Theme.of(context).colorScheme.primary,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const Spacer(),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: Theme.of(context).colorScheme.outline,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Row(
                            children: [
                              GestureDetector(
                                onTap: () => cartC.decreaseQty(model.product),
                                child: Icon(
                                  Icons.remove,
                                  color: Theme.of(context).colorScheme.primary,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Container(
                                height: 16,
                                width: 1,
                                color: Colors.black.withOpacity(0.2),
                              ),
                              const SizedBox(width: 8),
                              GestureDetector(
                                onTap: () => cartC.addToCart(model.product),
                                child: Icon(
                                  Icons.add,
                                  color: Theme.of(context).colorScheme.primary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
