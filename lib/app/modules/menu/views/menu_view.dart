import 'package:flow_kasir/app/modules/menu/views/widgets/tab_switch.dart'
    show CustomSwitch;
import 'package:flow_kasir/app/views/menu/category_view.dart';
import 'package:flow_kasir/app/views/menu/product_view.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/menu_controller.dart';

class MenuView extends GetView<MenuPageController> {
  const MenuView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        surfaceTintColor: Colors.transparent,
        actionsPadding: EdgeInsets.symmetric(horizontal: 16),
        title: Text('Menu', style: Theme.of(context).textTheme.headlineLarge),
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
      body: Center(
        child: Column(
          children: [
            SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Obx(
                () => CustomSwitch(
                  selectedIndex: controller.selectedTab.value,
                  onChanged: (index) => controller.changeTab(index),
                ),
              ),
            ),
            Expanded(
              child: Obx(() {
                if (controller.selectedTab.value == 0) {
                  return ProductView();
                } else {
                  return CategoryView();
                }
              }),
            ),
          ],
        ),
      ),
    );
  }
}
