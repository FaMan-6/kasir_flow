import 'package:flow_kasir/app/controllers/cart_controller.dart';
import 'package:flow_kasir/app/controllers/data_controller.dart';
import 'package:flow_kasir/app/data/models/category_model.dart';
import 'package:flow_kasir/app/data/models/product_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:get/get.dart';

class BillsController extends GetxController {
  final dataApp = Get.find<DataController>();
  final cartController = Get.find<CartController>();
  final selectedCategory = 0.obs;
  final scrollController = ScrollController();
  final selectedCategoryData = Rxn<CategoryModel>();
  final TextEditingController searchController = TextEditingController();
  final searchQuery = ''.obs;

  RxBool showBottomButton = true.obs;

  final count = 0.obs;
  //TODO: Implement BillsController

  @override
  void onInit() {
    super.onInit();

    scrollController.addListener(() {
      if (scrollController.offset > 100 &&
          scrollController.position.userScrollDirection ==
              ScrollDirection.reverse) {
        showBottomButton.value = false;
      }

      if (scrollController.position.userScrollDirection ==
          ScrollDirection.forward) {
        showBottomButton.value = true;
      }
    });
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  void selectCategory(CategoryModel? category, int index) {
    selectedCategory.value = index;
    selectedCategoryData.value = category;
    print(selectedCategory.value);
  }

  void updateSearch(String value) {
    searchQuery.value = value;
  }

  List<ProductModel> get filteredProducts {
    final selected = selectedCategoryData.value;
    final search = searchQuery.value.toLowerCase();

    return dataApp.products.where((product) {
      // FILTER CATEGORY
      final matchCategory =
          selected == null || product.category.id == selected.id;

      // FILTER SEARCH
      final matchSearch = product.name.toLowerCase().contains(search);

      return matchCategory && matchSearch;
    }).toList();
  }

  void addQty(ProductModel product) {
    cartController.addToCart(product);
  }

  void removeQty(ProductModel product) {
    cartController.decreaseQty(product);
    print(count.value);
  }
}
