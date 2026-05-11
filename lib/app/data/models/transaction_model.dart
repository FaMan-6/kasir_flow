class TransactionHistoryModel {
  final int transactionId;
  final String transactionCode;
  final int totalPrice;
  final int totalItem;
  final DateTime createdAt;

  TransactionHistoryModel({
    required this.transactionId,
    required this.transactionCode,
    required this.totalPrice,
    required this.totalItem,
    required this.createdAt,
  });

  factory TransactionHistoryModel.fromJson(Map<String, dynamic> json) {
    return TransactionHistoryModel(
      transactionId: json['transaction_id'] ?? 0,
      transactionCode: json['transaction_code'] ?? '-',
      totalPrice: json['total_price'] ?? 0,
      totalItem: json['total_item'] ?? 0,
      createdAt: DateTime.parse(json['created_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'transaction_id': transactionId,
      'transaction_code': transactionCode,
      'total_price': totalPrice,
      'total_item': totalItem,
      'created_at': createdAt.toIso8601String(),
    };
  }
}
