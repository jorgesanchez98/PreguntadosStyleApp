class User {
  final String employeeId;
  final String token;

  User({required this.employeeId, required this.token});

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      employeeId: json['employee_id'],
      token: json['token'],
    );
  }
}
