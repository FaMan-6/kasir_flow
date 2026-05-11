import 'package:flow_kasir/app/modules/menu/controllers/menu_controller.dart';
import 'package:flow_kasir/app/modules/menu/views/widgets/fab.dart';
import 'package:flow_kasir/app/modules/menu/views/widgets/product_card.dart';
import 'package:flow_kasir/app/views/widgets/search_field.dart';
import 'package:flow_kasir/app/routes/app_pages.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

class ProductView extends GetView<MenuPageController> {
  const ProductView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        surfaceTintColor: Colors.transparent,
        flexibleSpace: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: SearchField(
            controller: controller.searchProductController,
            onChanged: (query) => controller.updateProductSearch(query),
          ),
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              SizedBox(height: 10),
              Expanded(
                child: Obx(() {
                  if (controller.dataApp.products.isEmpty) {
                    return const Center(child: Text('No data'));
                  }
                  if (controller.dataApp.isLoading.value) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  final data = controller.filteredProducts;
                  return RefreshIndicator(
                    onRefresh: () => controller.dataApp.getProduct(),
                    child: ListView.builder(
                      controller: controller.scrollController,
                      physics: const AlwaysScrollableScrollPhysics(),
                      itemCount: data.length,
                      itemBuilder: (context, index) {
                        final singelData = data[index];
                        return ProductCard(model: singelData);
                      },
                    ),
                  );
                }),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: Obx(
        () => AnimatedSwitcher(
          duration: const Duration(milliseconds: 250),
          transitionBuilder: (child, animation) {
            return SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0, 1),
                end: Offset.zero,
              ).animate(animation),
              child: FadeTransition(opacity: animation, child: child),
            );
          },
          child: controller.showFab.value
              ? CustomFab(
                  key: const ValueKey("fab"),
                  onPressed: () => Get.toNamed(Routes.ADD_PRODUCT),
                )
              : const SizedBox.shrink(key: ValueKey("empty")),
        ),
      ),
    );
  }
}
