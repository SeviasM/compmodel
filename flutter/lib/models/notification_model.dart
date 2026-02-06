/// NotificationModel representing a user notification
class NotificationModel {
  final int? id;
  final int userId;
  final String message;
  final bool isRead;
  final DateTime createdAt;

  NotificationModel({
    this.id,
    required this.userId,
    required this.message,
    required this.isRead,
    required this.createdAt,
  });

  /// Convert NotificationModel object to Map for database operations
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'message': message,
      'isRead': isRead ? 1 : 0,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  /// Create NotificationModel object from Map (database result)
  factory NotificationModel.fromMap(Map<String, dynamic> map) {
    return NotificationModel(
      id: map['id'] as int?,
      userId: map['userId'] as int,
      message: map['message'] as String,
      isRead: (map['isRead'] as int) == 1,
      createdAt: DateTime.parse(map['createdAt'] as String),
    );
  }

  /// Create a copy of NotificationModel with updated fields
  NotificationModel copyWith({
    int? id,
    int? userId,
    String? message,
    bool? isRead,
    DateTime? createdAt,
  }) {
    return NotificationModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      message: message ?? this.message,
      isRead: isRead ?? this.isRead,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
