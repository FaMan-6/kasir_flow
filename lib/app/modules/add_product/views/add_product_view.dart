import 'package:flow_kasir/app/modules/add_product/views/widgets/field.dart';
import 'package:flow_kasir/app/modules/add_product/views/widgets/image_field.dart';
import 'package:flow_kasir/app/modules/add_product/views/widgets/save_button.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/add_product_controller.dart';

class AddProductView extends GetView<AddProductController> {
  const AddProductView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          'Add Menu',
          style: Theme.of(
            context,
          ).textTheme.headlineLarge!.copyWith(fontSize: 24),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: ListView(
          children: [
            Form(
              key: controller.formKey,
              child: Column(
                children: [
                  ImageField(),
                  SizedBox(height: 32),
                  MenuField(controller: controller.menuController),
                  SizedBox(height: 24),
                  CategoryField(
                    controller: controller.categoryController,
                    ontap: () => controller.chooseCategory(context),
                  ),
                  SizedBox(height: 24),
                  PriceField(controller: controller.priceController),
                  SizedBox(height: 24),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Theme.of(context).cardTheme.color,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(24),
            topRight: Radius.circular(24),
          ),
          border: Border(
            top: BorderSide(
              color: Theme.of(context).colorScheme.outline,
              width: 1,
            ),
          ),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SaveButton(
              title: 'Save Product',
              onSave: () {
                if (controller.formKey.currentState!.validate()) {
                  controller.addProduct();
                }
              },
            ),
            SizedBox(height: 16),
            Text('Discard Change'),
          ],
        ),
      ),
    );
  }
}
