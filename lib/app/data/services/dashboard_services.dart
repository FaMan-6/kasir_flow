import 'package:flow_kasir/app/data/functions/store_data.dart';
import 'package:flow_kasir/app/data/models/dashboard_summary_model.dart';
import 'package:flow_kasir/app/data/models/sales_chart_model.dart';
import 'package:flow_kasir/app/data/models/transaction_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class DashboardServices {
  final supabase = Supabase.instance.client.schema('pos');

  final storeData = StoreData();

  Future<DashboardSummaryModel> getDashboardData() async {
    try {
      final storeId = await storeData.getStoreId();

      final response = await supabase.rpc(
        'get_dashboard_summary',
        params: {'p_store_id': storeId},
      );

      print('DASHBOARD SERVICE: $response');

      if (response == null || response.isEmpty) {
        return DashboardSummaryModel();
      }

      return DashboardSummaryModel.fromJson(response[0]);
    } catch (e) {
      print('DASHBOARD SERVICE ERROR: $e');

      return DashboardSummaryModel();
    }
  }

  Future<List<SalesChartModel>> getChartData() async {
    print('DASHBOARD SERVICE: get chart data running...');
    try {
      final storeId = await storeData.getStoreId();

      final response = await supabase.rpc(
        'get_daily_income',
        params: {'p_store_id': storeId, 'p_days': 7},
      );

      print('DASHBOARD SERVICE: chart response: $response');

      if (response == null || response.isEmpty) {
        return [];
      }
      return (response as List)
          .map((e) => SalesChartModel.fromJson(e))
          .toList();
    } catch (e) {
      print('DASHBOARD SERVICE ERROR: $e');

      return [];
    }
  }

  Future<List<TransactionHistoryModel>> getTransactionHistory() async {
    try {
      final storeId = await storeData.getStoreId();

      final response = await supabase.rpc(
        'get_transaction_history',

        params: {'p_store_id': storeId},
      );

      if (response == null || response.isEmpty) {
        return [];
      }

      return (response as List)
          .map((e) => TransactionHistoryModel.fromJson(e))
          .toList();
    } catch (e) {
      print('TRANSACTION HISTORY ERROR: $e');

      return [];
    }
  }
}
