import 'package:flow_kasir/app/data/models/dashboard_summary_model.dart';
import 'package:flow_kasir/app/data/models/sales_chart_model.dart';
import 'package:flow_kasir/app/data/models/transaction_detail_model.dart';
import 'package:flow_kasir/app/data/models/transaction_model.dart';
import 'package:flow_kasir/app/data/services/dashboard_services.dart';
import 'package:flow_kasir/app/data/services/transaction_services.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class GetDataController extends GetxController {
  final dashboardServices = DashboardServices();
  final transactionServices = TransactionServices();

  var dashboardData = Rxn<DashboardSummaryModel>();
  RealtimeChannel? dashboardChannel;

  var chartData = RxList<SalesChartModel>();

  final salesScrollC = ScrollController();

  RxList<TransactionHistoryModel> transactionHistory =
      <TransactionHistoryModel>[].obs;

  RxList<TransactionDetailModel> transactionDetail =
      <TransactionDetailModel>[].obs;

  @override
  void onInit() async {
    print('GET DATA CONTROLLER: running...');
    await getDashboardData();
    print('GET DATA CONTROLLER: get dashboard data success');
    print('GET DATA CONTROLLER: get chart data running...');
    await getChartData();
    scrollToLast();
    getTransactionHistory();
    initRealtimeDashboard();

    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    dashboardChannel?.unsubscribe();

    super.onClose();
  }

  Future<void> getDashboardData() async {
    try {
      final data = await dashboardServices.getDashboardData();
      dashboardData.value = data;
      print('GET DATA CONTROLLER: $data');
    } catch (e) {
      print('GET DATA CONTROLLER ERROR: $e');
    }
  }

  void initRealtimeDashboard() {
    dashboardChannel = Supabase.instance.client
        .channel('dashboard-realtime')
        .onPostgresChanges(
          event: PostgresChangeEvent.all,
          schema: 'pos',
          table: 'transactions',
          callback: (payload) async {
            debugPrint('HOME DASHBOARD REALTIME: $payload');
            await getDashboardData();
            await getTransactionHistory();
            await getChartData();
          },
        )
        .subscribe();
  }

  Future<void> getChartData() async {
    try {
      final data = await dashboardServices.getChartData();
      print('GET DATA CONTROLLER: $data');
      chartData.value = data;
    } catch (e) {
      print('GET DATA CONTROLLER ERROR: $e');
    }
  }

  Future<void> scrollToLast() async {
    print('SCROLL TO LAST DATA IS RUNNING...');
    await Future.delayed(const Duration(milliseconds: 200));

    if (!salesScrollC.hasClients) return;

    salesScrollC.animateTo(
      salesScrollC.position.maxScrollExtent,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeOut,
    );
  }

  Future<void> refresh() async {
    await getDashboardData();
    await getChartData();
    await getTransactionHistory();
  }

  Future<void> getTransactionHistory() async {
    final result = await dashboardServices.getTransactionHistory();

    transactionHistory.value = result;
  }

  Future<void> getDetailTransaction(int transactionId) async {
    try {
      final result = await transactionServices.getDetailTransaction(
        transactionId,
      );

      transactionDetail.value = result;
    } catch (e) {
      print('GET DETAIL TRANSACTION ERROR: $e');
    }
  }
}
