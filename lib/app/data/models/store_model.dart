class StoreModel {
  final int id;
  final String? name;
  final String? phone;
  final String? address;
  final String userId;
  final String email;

  StoreModel({
    required this.id,
    this.name,
    this.phone,
    this.address,
    required this.userId,
    required this.email,
  });

  factory StoreModel.fromJson(Map<String, dynamic> json) {
    return StoreModel(
      id: json['id'],
      name: json['name'],
      phone: json['phone'],
      address: json['address'],
      userId: json['id_user'],
      email: json['email'],
    );
  }
}
