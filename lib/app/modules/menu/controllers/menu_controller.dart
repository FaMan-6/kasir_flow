import 'package:flow_kasir/app/controllers/data_controller.dart';
import 'package:flow_kasir/app/data/models/category_model.dart';
import 'package:flow_kasir/app/data/models/product_model.dart';
import 'package:flow_kasir/app/data/services/category_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

import 'package:get/get.dart';

class MenuPageController extends GetxController with StateMixin<List<dynamic>> {
  final categoryServices = CategoryService();

  final selectedTab = 0.obs;
  final scrollController = ScrollController();
  final categoryScrollController = ScrollController();
  final newCategoryController = TextEditingController();
  final searchProductController = TextEditingController();
  final searchCategoryController = TextEditingController();

  final searchProductQuery = ''.obs;
  final searchCategoryQuery = ''.obs;

  RxBool showFab = true.obs;
  RxBool showCategoryFab = true.obs;

  final dataApp = Get.find<DataController>();

  @override
  void onInit() {
    super.onInit();

    scrollController.addListener(() {
      final direction = scrollController.position.userScrollDirection;

      if (direction == ScrollDirection.reverse) {
        showFab.value = false;
      }

      if (direction == ScrollDirection.forward) {
        showFab.value = true;
      }
    });

    categoryScrollController.addListener(() {
      final direction = categoryScrollController.position.userScrollDirection;

      if (direction == ScrollDirection.reverse) {
        showCategoryFab.value = false;
      }

      if (direction == ScrollDirection.forward) {
        showCategoryFab.value = true;
      }
    });
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    scrollController.dispose();
    categoryScrollController.dispose();

    super.onClose();
  }

  void changeTab(int index) {
    selectedTab.value = index;
  }

  Future<void> addCategory() async {
    try {
      await categoryServices.addCategory(newCategoryController.text);
      print('PRODUCT CONTROLLER: category added');
    } catch (e) {
      print('PRODUCT CONTROLLER ERROR: $e');
    }
  }

  void updateProductSearch(String value) {
    searchProductQuery.value = value;
  }

  List<ProductModel> get filteredProducts {
    final search = searchProductQuery.value.toLowerCase();

    return dataApp.products
        .where((product) => product.name.toLowerCase().contains(search))
        .toList();
  }

  void updateCategorySearch(String value) {
    searchCategoryQuery.value = value;
  }

  List<CategoryModel> get filteredCategories {
    final search = searchCategoryQuery.value.toLowerCase();

    return dataApp.categories
        .where((category) => category.name.toLowerCase().contains(search))
        .toList();
  }
}
