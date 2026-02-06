/// User model representing a SmartHealth user account
class User {
  final int? id;
  final String fullName;
  final String email;
  final String password;
  final String membershipNumber;
  final String medicalPlan;
  final DateTime createdAt;

  User({
    this.id,
    required this.fullName,
    required this.email,
    required this.password,
    required this.membershipNumber,
    required this.medicalPlan,
    required this.createdAt,
  });

  /// Convert User object to Map for database operations
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'fullName': fullName,
      'email': email,
      'password': password,
      'membershipNumber': membershipNumber,
      'medicalPlan': medicalPlan,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  /// Create User object from Map (database result)
  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      id: map['id'] as int?,
      fullName: map['fullName'] as String,
      email: map['email'] as String,
      password: map['password'] as String,
      membershipNumber: map['membershipNumber'] as String,
      medicalPlan: map['medicalPlan'] as String,
      createdAt: DateTime.parse(map['createdAt'] as String),
    );
  }

  /// Create a copy of User with updated fields
  User copyWith({
    int? id,
    String? fullName,
    String? email,
    String? password,
    String? membershipNumber,
    String? medicalPlan,
    DateTime? createdAt,
  }) {
    return User(
      id: id ?? this.id,
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      password: password ?? this.password,
      membershipNumber: membershipNumber ?? this.membershipNumber,
      medicalPlan: medicalPlan ?? this.medicalPlan,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
