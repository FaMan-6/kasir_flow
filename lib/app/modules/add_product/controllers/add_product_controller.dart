import 'package:flow_kasir/app/data/functions/formatter.dart';
import 'package:flow_kasir/app/data/functions/store_data.dart';
import 'package:flow_kasir/app/data/models/category_model.dart';
import 'package:flow_kasir/app/data/services/category_service.dart';
import 'package:flow_kasir/app/data/services/product_services.dart';
import 'package:flow_kasir/app/modules/add_product/views/widgets/show_category.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class AddProductController extends GetxController {
  final categoryServices = CategoryService();
  final productServices = ProductServices();
  final storeData = StoreData();

  final formKey = GlobalKey<FormState>();
  final TextEditingController menuController = TextEditingController();
  final TextEditingController categoryController = TextEditingController();
  final TextEditingController priceController = TextEditingController();
  final TextEditingController newCategoryController = TextEditingController();

  var selectedCategoryId = 0;

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  Future<void> chooseCategory(BuildContext context) async {
    final categories = await getCategory();
    final selectedCategory = await ShowCategory.show(
      context,
      categories: categories,
      onSave: addCategory,
      controller: newCategoryController,
    );

    if (selectedCategory != null) {
      print(selectedCategory);
      categoryController.text = selectedCategory.name;
      selectedCategoryId = selectedCategory.id;
    }
  }

  Future<void> addCategory() async {
    try {
      await categoryServices.addCategory(newCategoryController.text);
      print('PRODUCT CONTROLLER: category added');
    } catch (e) {
      print('PRODUCT CONTROLLER ERROR: $e');
    }
  }

  Future<List<CategoryModel>> getCategory() async {
    try {
      return await categoryServices.getCategory();
    } catch (e) {
      print('PRODUCT CONTROLLER ERROR: $e');
      return [];
    }
  }

  Future<void> addProduct() async {
    try {
      await productServices.addProduct(
        menuController.text,
        CustomFormatter().rawPrice(priceController.text),
        await storeData.getStoreId(),
        selectedCategoryId,
      );
      print('PRODUCT CONTROLLER: product added');
      Get.back();
    } catch (e) {
      print('PRODUCT CONTROLLER ERROR: $e');
    }
  }
}
