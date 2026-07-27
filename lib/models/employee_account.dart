class EmployeeAccount {
  final int? id;
  final String name;
  final String email;
  final String password;

  const EmployeeAccount({
    this.id,
    required this.name,
    required this.email,
    required this.password,
  });

  Map<String, Object?> toMap() {
    return {'id': id, 'name': name, 'email': email, 'password': password};
  }

  factory EmployeeAccount.fromMap(Map<String, Object?> map) {
    return EmployeeAccount(
      id: map['id'] as int?,
      name: map['name'] as String,
      email: map['email'] as String,
      password: map['password'] as String,
    );
  }
}
