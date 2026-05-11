class TransactionDetailModel {
  final String transactionCode;
  final int totalPrice;
  final String paymentMethod;
  final DateTime createdAt;

  final String productName;
  final String productCategory;

  final int qty;
  final int productPrice;
  final int subtotal;

  TransactionDetailModel({
    required this.transactionCode,
    required this.totalPrice,
    required this.paymentMethod,
    required this.createdAt,
    required this.productName,
    required this.productCategory,
    required this.qty,
    required this.productPrice,
    required this.subtotal,
  });

  factory TransactionDetailModel.fromJson(Map<String, dynamic> json) {
    return TransactionDetailModel(
      transactionCode: json['transaction_code'] ?? '-',
      totalPrice: json['total_price'] ?? 0,
      paymentMethod: json['payment_method'] ?? '-',
      createdAt: DateTime.parse(json['created_at']),

      productName: json['product_name'] ?? '-',
      productCategory: json['product_category'] ?? '-',

      qty: json['qty'] ?? 0,
      productPrice: json['product_price'] ?? 0,
      subtotal: json['subtotal'] ?? 0,
    );
  }
}
