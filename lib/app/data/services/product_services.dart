import 'package:flow_kasir/app/data/models/product_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ProductServices {
  final supabse = Supabase.instance.client.schema('pos');

  Future<void> addProduct(
    String name,
    int price,
    int storeId,
    int categoryId,
  ) async {
    try {
      await supabse.rpc(
        'add_product',
        params: {
          'p_name': name,
          'p_price': price,
          'p_store_id': storeId,
          'p_category_id': categoryId,
        },
      );
      print('PRODUCT SERVICE: add $name product success');
    } catch (e) {
      print('PRODUCT SERVICE ERROR: $e');
    }
  }

  Future<List<ProductModel>> getProduct(int storeId) async {
    print('PRODUCT SERVICE: get product running...');
    print('PRODUCT SERVICE: store id= $storeId');
    try {
      final response = await supabse.rpc(
        'get_products',
        params: {'p_store_id': storeId},
      );
      print('PRODUCT SERVICE: $response');
      final data = List<Map<String, dynamic>>.from(response);
      print('PRODUCT SERVICE: conferted to map');
      final result = data.map((e) {
        print('MAPPING DATA: $e'); // ⬅️ ini penting
        return ProductModel.fromJson(e);
      }).toList();
      ;
      print('PRODUCT SERVICE: converted to list');
      return result;
    } catch (e) {
      print('PRODUCT SERVICE ERROR: $e');
      return [];
    }
  }
}
