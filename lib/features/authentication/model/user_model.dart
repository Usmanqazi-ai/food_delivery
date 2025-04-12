class UserModel {
  final String? id;
  final String name;
  final String email;
  final String password;
  final String deviceToken;

  const UserModel({
    this.id,
    required this.name,
    required this.email,
    required this.deviceToken,
    required this.password,
  });

  toJason() {
    return {
      "name": name,
      "password": password,
      "email": email,
      "deviceToken": deviceToken
    };
  }

  // factory UserModel.fromFirebase(Map<String, dynamic> data, String id) {
  //   return UserModel(
  //     id: id,
  //     name: data["name"] ?? 'no value',
  //     email: data['email'] ?? '',
  //     password: 'password',
  //   );
  // }
}
