import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flow_kasir/app/controllers/get_data_controller.dart';
import 'package:flow_kasir/app/data/functions/date_helper.dart';
import 'package:flow_kasir/app/data/functions/formatter.dart';
import 'package:flow_kasir/app/data/models/sales_chart_model.dart';

class HomeController extends GetxController {
  final dateHelper = DateHelper();

  final getData = Get.find<GetDataController>();

  final customFormatter = CustomFormatter();

  var date = ''.obs;

  RxList<SalesChartModel> chartData = <SalesChartModel>[].obs;

  final isLoadingDashboard = false.obs;

  final maxBarHeight = 230.0;

  late final RxInt selectedIndex;

  /// SALES
  List<double> get sales {
    return chartData.map((e) {
      return e.totalSales.toDouble();
    }).toList();
  }

  /// DAYS
  List<String> get days {
    return chartData.map((e) {
      final weekday = e.date.weekday;

      switch (weekday) {
        case 1:
          return 'MON';

        case 2:
          return 'TUE';

        case 3:
          return 'WED';

        case 4:
          return 'THU';

        case 5:
          return 'FRI';

        case 6:
          return 'SAT';

        default:
          return 'SUN';
      }
    }).toList();
  }

  /// MAX VALUE
  double get maxValue {
    if (sales.isEmpty) return 0;

    return sales.reduce((a, b) => a > b ? a : b);
  }

  @override
  void onInit() {
    super.onInit();

    print('ON INIT HOME CONTROLLER IS RUNNING...');

    date.value = dateHelper.getFullDate();

    selectedIndex = 0.obs;

    // ambil reactive data
    chartData.bindStream(getData.chartData.stream);

    // otomatis pindah ke data terakhir kalau data berubah
    ever(chartData, (_) {
      if (chartData.isNotEmpty) {
        selectedIndex.value = chartData.length - 1;
      }
    });
  }

  @override
  void onReady() {
    // print('ON READY HOME CONTROLLER IS RUNNING...');
    super.onReady();

    // WidgetsBinding.instance.addPostFrameCallback((_) {
    //   if (!salesScrollC.hasClients) {
    //     print('NO CLIENTS');
    //     return;
    //   }

    //   print('SCROLL TO LAST DATA');

    //   salesScrollC.animateTo(
    //     salesScrollC.position.maxScrollExtent,

    //     duration: const Duration(milliseconds: 500),

    //     curve: Curves.easeOut,
    //   );
    // });
  }

  @override
  void onClose() {
    getData.salesScrollC.dispose();

    super.onClose();
  }
}
