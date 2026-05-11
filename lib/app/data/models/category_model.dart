class CategoryModel {
  final int id;
  final String name;
  final int? storeId;
  final int? totalProducts;

  CategoryModel({
    required this.id,
    required this.name,
    this.storeId,
    required this.totalProducts,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'],
      name: json['name'],
      storeId: json['store_id'],
      totalProducts: json['total_product'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'p_name': name, 'p_store_id': storeId};
  }
}
