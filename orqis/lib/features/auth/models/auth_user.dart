class AuthUser {
  final String id;
  final String name;
  final String email;
  final bool isDemo;
  final DateTime createdAt;

  const AuthUser({
    required this.id,
    required this.name,
    required this.email,
    this.isDemo = true,
    required this.createdAt,
  });

  static AuthUser defaultUser() {
    return AuthUser(
      id: 'USR-98241',
      name: 'Alex Sharma',
      email: 'alex.sharma@example.com',
      isDemo: true,
      createdAt: DateTime(2025, 1, 15),
    );
  }

  AuthUser copyWith({
    String? id,
    String? name,
    String? email,
    bool? isDemo,
    DateTime? createdAt,
  }) {
    return AuthUser(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      isDemo: isDemo ?? this.isDemo,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AuthUser &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          email == other.email;

  @override
  int get hashCode => id.hashCode ^ email.hashCode;
}
