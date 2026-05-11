import 'package:flow_kasir/app/data/models/product_model.dart';
import 'package:get/get.dart';

class CartModel {
  final ProductModel product;
  RxInt quantity;

  CartModel({required this.product, required this.quantity});

  int get subtotal => product.price * quantity.value;
}
