/// Claim model representing a medical claim submission
class Claim {
  final int? id;
  final int userId;
  final String claimTitle;
  final double amount;
  final DateTime date;
  final String status; // Pending, Approved, Rejected
  final String? document;
  final DateTime createdAt;

  Claim({
    this.id,
    required this.userId,
    required this.claimTitle,
    required this.amount,
    required this.date,
    required this.status,
    this.document,
    required this.createdAt,
  });

  /// Convert Claim object to Map for database operations
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'claimTitle': claimTitle,
      'amount': amount,
      'date': date.toIso8601String(),
      'status': status,
      'document': document,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  /// Create Claim object from Map (database result)
  factory Claim.fromMap(Map<String, dynamic> map) {
    return Claim(
      id: map['id'] as int?,
      userId: map['userId'] as int,
      claimTitle: map['claimTitle'] as String,
      amount: map['amount'] as double,
      date: DateTime.parse(map['date'] as String),
      status: map['status'] as String,
      document: map['document'] as String?,
      createdAt: DateTime.parse(map['createdAt'] as String),
    );
  }

  /// Create a copy of Claim with updated fields
  Claim copyWith({
    int? id,
    int? userId,
    String? claimTitle,
    double? amount,
    DateTime? date,
    String? status,
    String? document,
    DateTime? createdAt,
  }) {
    return Claim(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      claimTitle: claimTitle ?? this.claimTitle,
      amount: amount ?? this.amount,
      date: date ?? this.date,
      status: status ?? this.status,
      document: document ?? this.document,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
