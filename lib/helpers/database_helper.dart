import 'dart:convert';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  static Database? _database;

  factory DatabaseHelper() => _instance;

  DatabaseHelper._internal();

  Future<Database> get database async {
    _database ??= await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'booking_app.db');

    return await openDatabase(path, version: 1, onCreate: _onCreate);
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE users (
        id TEXT PRIMARY KEY,
        name TEXT,
        phone TEXT,
        email TEXT,
        password TEXT,
        role TEXT
      );
    ''');

    await db.execute('''
      CREATE TABLE host_requests (
        id TEXT PRIMARY KEY,
        user_id TEXT,
        place_name TEXT,
        category TEXT,
        id_image TEXT,
        business_image TEXT,
        status TEXT
      );
    ''');

    await db.execute('''
      CREATE TABLE places (
        id TEXT PRIMARY KEY,
        host_id TEXT,
        name TEXT,
        description TEXT,
        category TEXT,
        images TEXT,
        allows_deposit INTEGER,
        working_hours TEXT,
        booking_periods TEXT
      );
    ''');

    await db.execute('''
      CREATE TABLE sections (
        id TEXT PRIMARY KEY,
        place_id TEXT,
        name TEXT,
        price REAL
      );
    ''');

    await db.execute('''
      CREATE TABLE bank_accounts (
        id TEXT PRIMARY KEY,
        host_id TEXT,
        bank_name TEXT,
        account_number TEXT,
        account_name TEXT
      );
    ''');

    await db.execute('''
      CREATE TABLE bookings (
        id TEXT PRIMARY KEY,
        client_id TEXT,
        place_id TEXT,
        section_id TEXT,
        date TEXT,
        start_time TEXT,
        end_time TEXT,
        status TEXT,
        amount_paid REAL,
        full_price REAL,
        receipt_image TEXT,
        barcode TEXT
      );
    ''');

    await db.execute('''
      CREATE TABLE favorites (
        client_id TEXT,
        place_id TEXT,
        PRIMARY KEY (client_id, place_id)
      );
    ''');
  }

  // يمكنك لاحقًا إضافة دوال لإضافة واسترجاع وتحديث البيانات هنا.
}
