class CashierModel {
  final int id;
  final String name;
  final String role;
  final bool isActive;

  CashierModel(this.id, this.name, this.role, this.isActive);

  CashierModel.fromJson(Map<String, dynamic> json)
    : id = json['id'],
      name = json['name'],
      role = json['role'],
      isActive = json['is_active'];
}
