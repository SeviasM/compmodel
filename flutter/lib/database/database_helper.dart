import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/user.dart';
import '../models/claim.dart';
import '../models/notification_model.dart';

/// Database helper class for managing SQLite database operations
/// Handles user authentication, claims, and notifications
class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  /// Get database instance, create if doesn't exist
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('smarthealth.db');
    return _database!;
  }

  /// Initialize database and create tables
  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  /// Create database tables
  Future _createDB(Database db, int version) async {
    // Users table
    await db.execute('''
      CREATE TABLE users (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        fullName TEXT NOT NULL,
        email TEXT NOT NULL UNIQUE,
        password TEXT NOT NULL,
        membershipNumber TEXT NOT NULL,
        medicalPlan TEXT NOT NULL,
        createdAt TEXT NOT NULL
      )
    ''');

    // Claims table
    await db.execute('''
      CREATE TABLE claims (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        userId INTEGER NOT NULL,
        claimTitle TEXT NOT NULL,
        amount REAL NOT NULL,
        date TEXT NOT NULL,
        status TEXT NOT NULL,
        document TEXT,
        createdAt TEXT NOT NULL,
        FOREIGN KEY (userId) REFERENCES users (id)
      )
    ''');

    // Notifications table
    await db.execute('''
      CREATE TABLE notifications (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        userId INTEGER NOT NULL,
        message TEXT NOT NULL,
        isRead INTEGER NOT NULL DEFAULT 0,
        createdAt TEXT NOT NULL,
        FOREIGN KEY (userId) REFERENCES users (id)
      )
    ''');

    // Insert demo data
    await _insertDemoData(db);
  }

  /// Insert demo/mock data for testing
  Future _insertDemoData(Database db) async {
    // Insert demo user
    await db.insert('users', {
      'fullName': 'Seviac Nust',
      'email': 'demo@smarthealth.com',
      'password': 'demo123',
      'membershipNumber': 'SH-2024-001',
      'medicalPlan': 'Premium Plan',
      'createdAt': DateTime.now().toIso8601String(),
    });

    // Insert demo claims
    final demoUserId = 1;
    final now = DateTime.now();

    await db.insert('claims', {
      'userId': demoUserId,
      'claimTitle': 'General Consultation',
      'amount': 850.00,
      'date': now.subtract(const Duration(days: 5)).toIso8601String(),
      'status': 'Approved',
      'document': 'invoice_001.pdf',
      'createdAt': now.subtract(const Duration(days: 5)).toIso8601String(),
    });

    await db.insert('claims', {
      'userId': demoUserId,
      'claimTitle': 'Blood Test',
      'amount': 1200.00,
      'date': now.subtract(const Duration(days: 10)).toIso8601String(),
      'status': 'Approved',
      'document': 'invoice_002.pdf',
      'createdAt': now.subtract(const Duration(days: 10)).toIso8601String(),
    });

    await db.insert('claims', {
      'userId': demoUserId,
      'claimTitle': 'Dental Checkup',
      'amount': 650.00,
      'date': now.subtract(const Duration(days: 3)).toIso8601String(),
      'status': 'Pending',
      'document': 'invoice_003.pdf',
      'createdAt': now.subtract(const Duration(days: 3)).toIso8601String(),
    });

    await db.insert('claims', {
      'userId': demoUserId,
      'claimTitle': 'X-Ray Imaging',
      'amount': 2500.00,
      'date': now.subtract(const Duration(days: 1)).toIso8601String(),
      'status': 'Rejected',
      'document': 'invoice_004.pdf',
      'createdAt': now.subtract(const Duration(days: 1)).toIso8601String(),
    });

    // Insert demo notifications
    await db.insert('notifications', {
      'userId': demoUserId,
      'message': 'Your claim #101 for General Consultation has been approved',
      'isRead': 0,
      'createdAt': now.subtract(const Duration(days: 2)).toIso8601String(),
    });

    await db.insert('notifications', {
      'userId': demoUserId,
      'message': 'Your claim #104 for Dental Checkup is under review',
      'isRead': 0,
      'createdAt': now.subtract(const Duration(days: 1)).toIso8601String(),
    });

    await db.insert('notifications', {
      'userId': demoUserId,
      'message': 'Welcome to SmartHealth! Your account has been created successfully',
      'isRead': 1,
      'createdAt': now.subtract(const Duration(days: 30)).toIso8601String(),
    });
  }

  // ==================== USER OPERATIONS ====================

  /// Register a new user
  Future<User> registerUser(User user) async {
    final db = await database;
    final id = await db.insert('users', user.toMap());
    return user.copyWith(id: id);
  }

  /// Login user with email and password
  Future<User?> loginUser(String email, String password) async {
    final db = await database;
    final results = await db.query(
      'users',
      where: 'email = ? AND password = ?',
      whereArgs: [email, password],
    );

    if (results.isNotEmpty) {
      return User.fromMap(results.first);
    }
    return null;
  }

  /// Get user by ID
  Future<User?> getUserById(int id) async {
    final db = await database;
    final results = await db.query(
      'users',
      where: 'id = ?',
      whereArgs: [id],
    );

    if (results.isNotEmpty) {
      return User.fromMap(results.first);
    }
    return null;
  }

  // ==================== CLAIM OPERATIONS ====================

  /// Create a new claim
  Future<Claim> createClaim(Claim claim) async {
    final db = await database;
    final id = await db.insert('claims', claim.toMap());
    return claim.copyWith(id: id);
  }

  /// Get all claims for a user
  Future<List<Claim>> getClaimsByUserId(int userId) async {
    final db = await database;
    final results = await db.query(
      'claims',
      where: 'userId = ?',
      whereArgs: [userId],
      orderBy: 'createdAt DESC',
    );

    return results.map((map) => Claim.fromMap(map)).toList();
  }

  /// Update claim status
  Future<int> updateClaimStatus(int claimId, String status) async {
    final db = await database;
    return await db.update(
      'claims',
      {'status': status},
      where: 'id = ?',
      whereArgs: [claimId],
    );
  }

  // ==================== NOTIFICATION OPERATIONS ====================

  /// Create a new notification
  Future<NotificationModel> createNotification(
      NotificationModel notification) async {
    final db = await database;
    final id = await db.insert('notifications', notification.toMap());
    return notification.copyWith(id: id);
  }

  /// Get all notifications for a user
  Future<List<NotificationModel>> getNotificationsByUserId(int userId) async {
    final db = await database;
    final results = await db.query(
      'notifications',
      where: 'userId = ?',
      whereArgs: [userId],
      orderBy: 'createdAt DESC',
    );

    return results.map((map) => NotificationModel.fromMap(map)).toList();
  }

  /// Mark notification as read
  Future<int> markNotificationAsRead(int notificationId) async {
    final db = await database;
    return await db.update(
      'notifications',
      {'isRead': 1},
      where: 'id = ?',
      whereArgs: [notificationId],
    );
  }

  /// Get unread notification count
  Future<int> getUnreadNotificationCount(int userId) async {
    final db = await database;
    final result = await db.rawQuery(
      'SELECT COUNT(*) as count FROM notifications WHERE userId = ? AND isRead = 0',
      [userId],
    );
    return Sqflite.firstIntValue(result) ?? 0;
  }

  /// Close database connection
  Future close() async {
    final db = await database;
    db.close();
  }
}
