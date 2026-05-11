import 'package:flow_kasir/app/data/models/cart_model.dart';
import 'package:flow_kasir/app/data/models/cashier_model.dart';
import 'package:flow_kasir/app/data/models/product_model.dart';
import 'package:get/get.dart';

class CartController extends GetxController {
  var carts = <CartModel>[].obs;

  bool get hasCart => carts.isNotEmpty;

  var servingCashier = Rxn<CashierModel>();

  var paymentMethod = ''.obs;
  double serviceChargePercent = 5;
  double taxPercent = 10;

  void addToCart(ProductModel product) {
    final index = carts.indexWhere((e) => e.product.id == product.id);
    if (index != -1) {
      carts[index].quantity.value++;
      carts.refresh();
    } else {
      carts.add(CartModel(product: product, quantity: 1.obs));
    }
  }

  void decreaseQty(ProductModel product) {
    final index = carts.indexWhere((item) => item.product.id == product.id);

    if (index != -1) {
      if (carts[index].quantity.value > 1) {
        carts[index].quantity.value--;
      } else {
        carts.removeAt(index);
      }
    }
  }

  // hapus item
  void removeItem(ProductModel product) {
    carts.removeWhere((item) => item.product.id == product.id);
  }

  // remove item with confirmation show dialog
  void removeItemWithConfirmation(ProductModel product) {
    Get.defaultDialog(
      title: 'Remove Item',
      middleText: 'Are you sure you want to remove this item?',
      textConfirm: 'Yes',
      textCancel: 'No',
      onConfirm: () {
        removeItem(product);
        Get.back();
      },
    );
  }

  RxInt getProductQty(ProductModel product) {
    final index = carts.indexWhere((item) => item.product.id == product.id);

    if (index != -1) {
      return carts[index].quantity;
    }

    return 0.obs;
  }

  RxInt get totalQty {
    return carts.fold(0.obs, (sum, item) => sum + item.quantity.value);
  }

  // total harga
  int get totalPrice {
    return carts.fold(0, (sum, item) => sum + item.subtotal);
  }

  int get serviceChargePrice {
    return (totalPrice * (serviceChargePercent / 100)).toInt();
  }

  int get taxPrice {
    return (totalPrice * (taxPercent / 100)).toInt();
  }

  int get grandTotal {
    return totalPrice + serviceChargePrice + taxPrice;
  }

  // clear cart
  void clearCart() {
    carts.clear();
  }
}
