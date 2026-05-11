import 'package:flow_kasir/app/data/functions/formatter.dart';
import 'package:flow_kasir/app/data/models/category_model.dart';
import 'package:flow_kasir/app/modules/bills/views/widgets/list_category.dart';
import 'package:flow_kasir/app/modules/bills/views/widgets/menu_card.dart';
import 'package:flow_kasir/app/routes/app_pages.dart';
import 'package:flow_kasir/app/views/widgets/search_field.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/bills_controller.dart';

class BillsView extends GetView<BillsController> {
  const BillsView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        surfaceTintColor: Colors.transparent,
        actionsPadding: EdgeInsets.symmetric(horizontal: 16),
        title: Text(
          'Cashier',
          style: Theme.of(context).textTheme.headlineLarge,
        ),
        actions: [
          Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.grey,
            ),
            padding: const EdgeInsets.all(8),
            child: const Icon(Icons.store),
          ),
        ],
      ),
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: Column(
              children: [
                SearchField(
                  controller: controller.searchController,
                  onChanged: (value) => controller.updateSearch(value),
                ),
                SizedBox(height: 16),
                ListCategory(),
                SizedBox(height: 16),
                Expanded(
                  child: Obx(() {
                    final data = controller.filteredProducts;
                    return ListView.builder(
                      controller: controller.scrollController,
                      itemCount: data.length,
                      itemBuilder: (context, index) {
                        final singleData = data[index];

                        return Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: MenuCard(model: singleData),
                        );
                      },
                    );
                  }),
                ),
              ],
            ),
          ),
          Obx(() {
            final isVisible =
                controller.cartController.carts.isNotEmpty &&
                controller.showBottomButton.value;

            return AnimatedPositioned(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeOut,
              bottom: isVisible ? 32 : -120,
              left: 20,
              right: 20,
              child: AnimatedOpacity(
                duration: const Duration(milliseconds: 300),
                opacity: isVisible ? 1 : 0,
                child: Container(
                  padding: const EdgeInsets.only(
                    top: 8,
                    bottom: 8,
                    left: 24,
                    right: 8,
                  ),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.primary,
                    borderRadius: BorderRadius.circular(50),
                    boxShadow: [
                      BoxShadow(
                        color: Theme.of(
                          context,
                        ).colorScheme.primary.withOpacity(0.4),
                        blurRadius: 5,
                        offset: Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                controller.cartController.totalQty.value
                                    .toString(),
                                style: Theme.of(context).textTheme.labelSmall!
                                    .copyWith(
                                      color: Theme.of(
                                        context,
                                      ).colorScheme.onPrimary,
                                    ),
                              ),
                              Text(
                                ' Items in Cart',
                                style: Theme.of(context).textTheme.labelSmall!
                                    .copyWith(
                                      color: Theme.of(
                                        context,
                                      ).colorScheme.onPrimary,
                                    ),
                              ),
                            ],
                          ),
                          SizedBox(
                            width: 120,
                            child: Text(
                              CustomFormatter().formatRupiahCurrency(
                                controller.cartController.totalPrice,
                              ),
                              style: Theme.of(context).textTheme.headlineSmall!
                                  .copyWith(
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.onPrimary,
                                    fontWeight: FontWeight.w900,
                                  ),
                              overflow: TextOverflow.ellipsis,
                              maxLines: 1,
                            ),
                          ),
                        ],
                      ),
                      GestureDetector(
                        onTap: () {
                          if (controller.cartController.hasCart) {
                            Get.toNamed(Routes.CHECKOUT);
                          }
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 30,
                            vertical: 12,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(50),
                            color: Theme.of(context).colorScheme.onPrimary,
                          ),
                          child: Row(
                            children: [
                              Text(
                                'View Order',
                                style: Theme.of(context).textTheme.bodyMedium!
                                    .copyWith(
                                      color: Theme.of(
                                        context,
                                      ).colorScheme.primary,
                                      fontWeight: FontWeight.bold,
                                    ),
                              ),
                              const SizedBox(width: 8),
                              Icon(
                                Icons.shopping_cart_outlined,
                                color: Theme.of(context).colorScheme.primary,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
