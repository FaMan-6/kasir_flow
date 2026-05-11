import 'package:flow_kasir/app/modules/bills/views/bills_view.dart';
import 'package:flow_kasir/app/modules/home/views/home_view.dart';
import 'package:flow_kasir/app/modules/menu/views/menu_view.dart';
import 'package:flow_kasir/app/modules/profile/views/profile_view.dart';
import 'package:flow_kasir/app/modules/stats/views/stats_view.dart';
import 'package:get/get.dart';

class MainController extends GetxController {
  //TODO: Implement MainController

  final currentIndex = 0.obs;
  final pages = [
    HomeView(),
    BillsView(),
    MenuView(),
    StatsView(),
    ProfileView(),
  ];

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

  void changeTab(int index) {
    currentIndex.value = index;
  }
}
