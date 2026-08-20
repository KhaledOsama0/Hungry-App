class UserModel {
  final String email;
  final String name;
  final String? image;
  final String? visa;
  final String? address;
  final String? token;
  final String? phone;

  UserModel({
    required this.email,
    required this.name,
    this.visa,
    this.address,
    this.token,
    this.image, this.phone,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      email: json["email"]    ?? "",
      name:  json["name"]     ?? "",
      image: json["image"]    ?? "",
      token: json["token"]    ?? "",
      visa:  json["Visa"]     ?? "",
    address: json["address"]  ?? "",
    phone: json["phone"]?.toString()      ?? "",
    );
  }
}
