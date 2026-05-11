import 'package:flow_kasir/app/data/functions/store_data.dart';
import 'package:flow_kasir/app/data/models/category_model.dart';
import 'package:flow_kasir/app/data/models/product_model.dart';
import 'package:flow_kasir/app/data/services/category_service.dart';
import 'package:flow_kasir/app/data/services/product_services.dart';
import 'package:get/get.dart';

class DataController extends GetxController {
  var isLoading = false.obs;
  var categories = <CategoryModel>[].obs;
  var products = <ProductModel>[].obs;

  final categoryServices = CategoryService();
  final productServices = ProductServices();
  final storeData = StoreData();
  //TODO: Implement DataController
  @override
  void onInit() {
    super.onInit();
    getCategory();
    getProduct();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  Future<void> getCategory() async {
    isLoading.value = true;
    try {
      final result = await categoryServices.getCategory();
      categories.value = result;
    } catch (e) {
      print('MENU CONTROLLER ERROR: $e');
      Get.showSnackbar(GetSnackBar(message: e.toString()));
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> getProduct() async {
    print('MENU CONTROLLER: get product running...');
    isLoading.value = true;
    try {
      final result = await productServices.getProduct(
        await storeData.getStoreId(),
      );
      products.value = result;
      print('MENU CONTROLLER: get product success');
    } catch (e) {
      print('MENU CONTROLLER ERROR: $e');
      Get.showSnackbar(GetSnackBar(message: e.toString()));
    } finally {
      isLoading.value = false;
    }
  }
}
