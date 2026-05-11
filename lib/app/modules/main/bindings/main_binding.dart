import 'package:flow_kasir/app/controllers/cart_controller.dart';
import 'package:flow_kasir/app/controllers/data_controller.dart';
import 'package:flow_kasir/app/controllers/get_data_controller.dart';
import 'package:flow_kasir/app/modules/bills/controllers/bills_controller.dart';
import 'package:flow_kasir/app/modules/home/controllers/home_controller.dart';
import 'package:flow_kasir/app/modules/menu/controllers/menu_controller.dart';
import 'package:flow_kasir/app/modules/profile/controllers/profile_controller.dart';
import 'package:flow_kasir/app/modules/stats/controllers/stats_controller.dart';
import 'package:get/get.dart';

import '../controllers/main_controller.dart';

class MainBinding extends Bindings {
  @override
  void dependencies() {
    // GLOBAL
    Get.put<DataController>(DataController(), permanent: true);
    Get.put<CartController>(CartController(), permanent: true);
    Get.put<GetDataController>(GetDataController(), permanent: true);

    // PAGE
    Get.lazyPut<MainController>(() => MainController());
    Get.lazyPut<HomeController>(() => HomeController());
    Get.lazyPut<BillsController>(() => BillsController());
    Get.lazyPut<MenuPageController>(() => MenuPageController());
    Get.lazyPut<StatsController>(() => StatsController());
    Get.lazyPut<ProfileController>(() => ProfileController());
  }
}
