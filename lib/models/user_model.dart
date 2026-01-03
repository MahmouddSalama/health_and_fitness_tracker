class UserModel {
  final String name;
  final String email;
  final String password;
  final String phone;
  final String age;
  final String rule;
  final bool admin;
  final String id;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.password,
    required this.phone,
    required this.age,
    required this.rule,
    required this.admin,
  });

  factory UserModel.fromJson(jsonData) {
    return UserModel(
      id: jsonData['id'],
      name: jsonData['name'],
      email: jsonData['email'],
      password: jsonData['password'],
      phone: jsonData['phone'],
      age: jsonData['age'],
      rule: jsonData['rule'],
      admin: jsonData['admin'],
    );
  }
}


