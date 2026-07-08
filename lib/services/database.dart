import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();

  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('somiti.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future<void> _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE members(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT,
        fatherName TEXT,
        phone TEXT,
        address TEXT,
        joinDate TEXT,
        monthlyFee INTEGER
      )
    ''');

    await db.execute('''
      CREATE TABLE payments(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        memberId INTEGER,
        month TEXT,
        year INTEGER,
        amount INTEGER,
        fine INTEGER,
        paidDate TEXT,
        status TEXT
      )
    ''');
  }

  // ===========================
  // MEMBER METHODS
  // ===========================

  Future<int> insertMember(Map<String, dynamic> member) async {
    final db = await database;

    return await db.insert(
      'members',
      member,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<int> updateMember(Map<String, dynamic> member) async {
    final db = await database;

    return await db.update(
      'members',
      member,
      where: 'id = ?',
      whereArgs: [member['id']],
    );
  }

  Future<List<Map<String, dynamic>>> getAllMembers() async {
    final db = await database;

    return await db.query(
      'members',
      orderBy: 'id DESC',
    );
  }

  Future<int> deleteMember(int id) async {
    final db = await database;

    return await db.delete(
      'members',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // ===========================
  // PAYMENT METHODS
  // ===========================

  Future<int> insertPayment(Map<String, dynamic> payment) async {
    final db = await database;

    return await db.insert(
      'payments',
      payment,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<Map<String, dynamic>>> getAllPayments() async {
    final db = await database;

    return await db.query(
      'payments',
      orderBy: 'id DESC',
    );
  }

  Future<bool> paymentExists(
    int memberId,
    String month,
    int year,
  ) async {
    final db = await database;

    final result = await db.query(
      'payments',
      where: 'memberId = ? AND month = ? AND year = ?',
      whereArgs: [memberId, month, year],
    );

    return result.isNotEmpty;
  }

  Future<int> deletePayment(int id) async {
    final db = await database;

    return await db.delete(
      'payments',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // ===========================
  // DASHBOARD METHODS
  // ===========================

  Future<int> getMemberCount() async {
    final db = await database;

    final result = await db.rawQuery(
      'SELECT COUNT(*) AS total FROM members',
    );

    return result.first['total'] as int;
  }

  Future<int> getPaymentCount() async {
    final db = await database;

    final result = await db.rawQuery(
      'SELECT COUNT(*) AS total FROM payments',
    );

    return result.first['total'] as int;
  }

  Future<int> getTotalCollection() async {
    final db = await database;

    final result = await db.rawQuery(
      'SELECT SUM(amount + fine) AS total FROM payments',
    );

    if (result.first['total'] == null) {
      return 0;
    }

    return result.first['total'] as int;
  }

  Future<int> getDueMemberCount() async {
    final memberCount = await getMemberCount();
    final paymentCount = await getPaymentCount();

    final due = memberCount - paymentCount;

    return due < 0 ? 0 : due;
  }
}