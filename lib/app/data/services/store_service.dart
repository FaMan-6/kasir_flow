import 'package:flow_kasir/app/data/models/cashier_model.dart';
import 'package:flow_kasir/app/data/models/store_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class StoreService {
  final supabase = Supabase.instance.client.schema('pos');
  final user = Supabase.instance.client.auth.currentUser!.id;
  Future<StoreModel> getStore() async {
    print('STORE SERVICE: user id $user');
    final response = await supabase.rpc(
      'get_store_profile',
      params: {'user_id': user},
    );
    print('STORE SERVICE: $response');
    return StoreModel.fromJson(response[0]);
  }

  Future<List<CashierModel>> getCashier() async {
    final storeId = await getStore().then((value) => value.id);
    final response = await supabase.rpc(
      'get_cashiers',
      params: {'p_store_id': storeId},
    );
    final data = (response as List)
        .map((e) => CashierModel.fromJson(e))
        .toList();
    print('STORE SERVICE: $response');

    return data;
  }
}
