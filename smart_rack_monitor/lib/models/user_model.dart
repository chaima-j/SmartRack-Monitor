class User {
  final String id;
  final String firstName;
  final String email;
  final String role;
  final DateTime createdAt;

  User({
    required this.id,
    required this.firstName,
    required this.email,
    required this.role,
    required this.createdAt,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['_id'],
      firstName: json['firstName'],
      email: json['email'],
      role: json['role'],
      createdAt: DateTime.parse(json['createdAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {'firstName': firstName, 'email': email, 'role': role};
  }
}
