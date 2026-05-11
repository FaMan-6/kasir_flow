import 'package:flow_kasir/app/controllers/get_data_controller.dart';
import 'package:flow_kasir/app/data/functions/date_helper.dart';
import 'package:flow_kasir/app/data/functions/formatter.dart';
import 'package:flow_kasir/app/data/models/transaction_model.dart';
import 'package:get/get.dart';

class StatsController extends GetxController {
  //TODO: Implement StatsController

  final getData = Get.find<GetDataController>();
  final dateHelper = DateHelper();
  final formatter = CustomFormatter();

  final count = 0.obs;
  RxList<TransactionHistoryModel> get trscData => getData.transactionHistory;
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

  void increment() => count.value++;
}
