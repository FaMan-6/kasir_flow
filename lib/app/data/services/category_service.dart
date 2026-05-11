import 'package:flow_kasir/app/data/functions/store_data.dart';
import 'package:flow_kasir/app/data/models/category_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class CategoryService {
  final supabase = Supabase.instance.client.schema('pos');
  final storeData = StoreData();

  Future<void> addCategory(String name) async {
    try {
      final storeId = await storeData.getStoreId();
      print('CATEGORY SERVICE: Name: $name, Store Id: $storeId');
      await supabase.rpc(
        'add_category',
        params: {'p_name': name, 'p_store_id': storeId},
      );
      print('CATEGORY SERVICE: add $name category success');
    } catch (e) {
      print('CATEGORY SERVICE ERROR: $e');
    }
  }

  Future<List<CategoryModel>> getCategory() async {
    try {
      final storeId = await storeData.getStoreId();
      final response = await supabase.rpc(
        'get_category',
        params: {'p_id': storeId},
      );
      print('CATEGORY SERVICE: $response');
      final data = List<Map<String, dynamic>>.from(response);
      return data.map((e) => CategoryModel.fromJson(e)).toList();
    } catch (e) {
      print('CATEGORY SERVICE ERROR: $e');
      return [];
    }
  }
}
