import 'package:flow_kasir/app/data/models/cart_model.dart';
import 'package:flow_kasir/app/data/models/transaction_detail_model.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class TransactionServices {
  final supabase = Supabase.instance.client.schema('pos');

  Future<void> saveTransaction({
    required int storeId,
    required int employeeId,
    required int totalPrice,
    required String paymentMethod,
    required List<CartModel> carts,
  }) async {
    try {
      /// 1. CREATE TRANSACTION
      final transactionResponse = await supabase.rpc(
        'create_transaction',
        params: {
          'p_store_id': storeId,
          'p_employee_id': employeeId,
          'p_total_price': totalPrice,
          'p_payment_method': paymentMethod,
        },
      );

      /// GET TRANSACTION ID
      final int transactionId = transactionResponse[0]['transaction_id'];

      /// 2. PREPARE ITEMS
      final items = carts.map((cart) {
        return {
          "product_id": cart.product.id,
          "quantity": cart.quantity.value,
          "price": cart.product.price,
          "subtotal": cart.subtotal,
        };
      }).toList();

      /// 3. INSERT ITEMS
      await supabase.rpc(
        'create_transaction_items',
        params: {'p_transaction_id': transactionId, 'p_items': items},
      );

      print('Transaction Saved');
    } catch (e) {
      print('Save Transaction Error: $e');
      rethrow;
    }
  }

  Future<List<TransactionDetailModel>> getDetailTransaction(
    int transactionId,
  ) async {
    try {
      final result = await supabase.rpc(
        'get_transaction_detail',
        params: {'p_transaction_id': transactionId},
      );
      print('GET DETAIL TRANSACTION: $result');

      return (result as List)
          .map((e) => TransactionDetailModel.fromJson(e))
          .toList();
    } catch (e) {
      print('GET DETAIL TRANSACTION ERROR: $e');
      rethrow;
    }
  }
}
