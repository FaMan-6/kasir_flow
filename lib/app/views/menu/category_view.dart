import 'package:flow_kasir/app/data/functions/show_dialog.dart';
import 'package:flow_kasir/app/data/models/category_model.dart';
import 'package:flow_kasir/app/modules/menu/controllers/menu_controller.dart';
import 'package:flow_kasir/app/modules/menu/views/widgets/category_card.dart';
import 'package:flow_kasir/app/modules/menu/views/widgets/fab.dart';
import 'package:flow_kasir/app/views/widgets/search_field.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

class CategoryView extends GetView<MenuPageController> {
  const CategoryView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        surfaceTintColor: Colors.transparent,
        flexibleSpace: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: SearchField(
            controller: controller.searchCategoryController,
            onChanged: (query) => controller.updateCategorySearch(query),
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
                  if (controller.dataApp.isLoading.value) {
                    return Center(child: CircularProgressIndicator());
                  }
                  final data = controller.filteredCategories;

                  if (data.isEmpty) {
                    return const Center(child: Text('No data'));
                  }
                  return RefreshIndicator(
                    onRefresh: () => controller.dataApp.getCategory(),
                    child: ListView.builder(
                      controller: controller.categoryScrollController,
                      physics: const AlwaysScrollableScrollPhysics(),
                      itemCount: data.length,
                      itemBuilder: (context, index) {
                        final modelData = data as List<CategoryModel>;
                        final singelData = modelData[index];
                        return CategoryCard(
                          name: singelData.name,
                          totalProducts: singelData.totalProducts!,
                        );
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
          child: controller.showCategoryFab.value
              ? CustomFab(
                  key: const ValueKey("fab"),
                  onPressed: () => ShowDialog.showAddCategorySheet(
                    context,
                    () => controller.addCategory(),
                    controller.newCategoryController,
                  ),
                )
              : const SizedBox.shrink(key: ValueKey("empty")),
        ),
      ),
    );
  }
}
