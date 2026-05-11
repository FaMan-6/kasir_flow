import 'package:flow_kasir/app/data/services/store_service.dart';

class StoreData {
  final service = StoreService();
  Future<int> getStoreId() async {
    final data = await service.getStore().then((value) => value.id);
    print('STORE DATA: store id collected ($data)');

    return data;
  }
}
