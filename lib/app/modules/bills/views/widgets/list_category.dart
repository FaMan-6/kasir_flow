import 'package:flow_kasir/app/modules/bills/controllers/bills_controller.dart';
import 'package:flow_kasir/app/modules/main/controllers/main_controller.dart';
import 'package:flow_kasir/app/modules/menu/controllers/menu_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ListCategory extends StatelessWidget {
  ListCategory({super.key});
  final controller = Get.find<BillsController>();
  final mainController = Get.find<MainController>();
  final menuController = Get.find<MenuPageController>();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Categories',
              style: Theme.of(
                context,
              ).textTheme.bodyLarge!.copyWith(fontWeight: FontWeight.bold),
            ),
            GestureDetector(
              onTap: () {
                mainController.changeTab(2);
                menuController.changeTab(1);
              },
              child: Text(
                'Show all',
                style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 16),
        SizedBox(
          height: 40,
          width: double.infinity,
          child: Obx(() {
            final c = controller.dataApp.categories;
            final selected = controller.selectedCategory.value;
            return ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: c.length + 1, // +1 untuk "Semua"
              itemBuilder: (context, index) {
                final isSelected = selected == index;

                // Handle "Semua"
                final title = index == 0 ? "All" : c[index - 1].name;

                final data = index == 0 ? null : c[index - 1];

                return GestureDetector(
                  onTap: () => controller.selectCategory(data, index),
                  child: Container(
                    margin: EdgeInsets.only(right: 8, bottom: 8, left: 8),
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? Theme.of(context).colorScheme.primary
                          : Theme.of(context).cardTheme.color,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: isSelected
                          ? [
                              BoxShadow(
                                color: Theme.of(
                                  context,
                                ).colorScheme.primary.withOpacity(0.4),
                                blurRadius: 5,
                                offset: Offset(0, 3),
                              ),
                            ]
                          : [],
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      title,
                      style: TextStyle(
                        color: isSelected ? Colors.white : Colors.black,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                );
              },
            );
          }),
        ),
      ],
    );
  }
}
