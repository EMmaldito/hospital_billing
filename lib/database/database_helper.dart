import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/patient.dart';
import '../models/item_category.dart';
import '../models/item.dart';
import '../models/billing.dart';
import '../models/billing_item.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  static Database? _database;

  factory DatabaseHelper() => _instance;

  DatabaseHelper._internal();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'hospital_billing.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE patients (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        age INTEGER,
        gender TEXT,
        contactNumber TEXT,
        address TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE item_categories (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE items (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        unitPrice REAL NOT NULL,
        categoryId INTEGER NOT NULL,
        FOREIGN KEY (categoryId) REFERENCES item_categories (id)
      )
    ''');

    await db.execute('''
      CREATE TABLE billings (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        patientId INTEGER NOT NULL,
        dateTime TEXT NOT NULL,
        totalAmount REAL NOT NULL,
        discountType TEXT,
        discountAmount REAL NOT NULL,
        finalTotal REAL NOT NULL,
        FOREIGN KEY (patientId) REFERENCES patients (id)
      )
    ''');

    await db.execute('''
      CREATE TABLE billing_items (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        billingId INTEGER NOT NULL,
        itemId INTEGER NOT NULL,
        itemName TEXT NOT NULL,
        quantity INTEGER NOT NULL,
        unitPrice REAL NOT NULL,
        subtotal REAL NOT NULL,
        FOREIGN KEY (billingId) REFERENCES billings (id),
        FOREIGN KEY (itemId) REFERENCES items (id)
      )
    ''');

    // Insert default categories
    await db.insert('item_categories', {'name': 'Laboratory'});
    await db.insert('item_categories', {'name': 'Procedure / Operation'});
    await db.insert('item_categories', {'name': 'Non-Drugs'});
    await db.insert('item_categories', {'name': 'Drugs and Medicines'});
    await db.insert('item_categories', {'name': 'Miscellaneous'});
  }

  // Patient operations
  Future<int> insertPatient(Patient patient) async {
    final db = await database;
    return await db.insert('patients', patient.toMap());
  }

  Future<List<Patient>> getPatients() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query('patients');
    return List.generate(maps.length, (i) => Patient.fromMap(maps[i]));
  }

  Future<Patient?> getPatient(int id) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'patients',
      where: 'id = ?',
      whereArgs: [id],
    );
    if (maps.isEmpty) return null;
    return Patient.fromMap(maps.first);
  }

  Future<int> updatePatient(Patient patient) async {
    final db = await database;
    return await db.update(
      'patients',
      patient.toMap(),
      where: 'id = ?',
      whereArgs: [patient.id],
    );
  }

  Future<int> deletePatient(int id) async {
    final db = await database;
    return await db.delete(
      'patients',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Item Category operations
  Future<int> insertItemCategory(ItemCategory category) async {
    final db = await database;
    return await db.insert('item_categories', category.toMap());
  }

  Future<List<ItemCategory>> getItemCategories() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query('item_categories');
    return List.generate(maps.length, (i) => ItemCategory.fromMap(maps[i]));
  }

  Future<int> updateItemCategory(ItemCategory category) async {
    final db = await database;
    return await db.update(
      'item_categories',
      category.toMap(),
      where: 'id = ?',
      whereArgs: [category.id],
    );
  }

  Future<int> deleteItemCategory(int id) async {
    final db = await database;
    return await db.delete(
      'item_categories',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Item operations
  Future<int> insertItem(Item item) async {
    final db = await database;
    return await db.insert('items', item.toMap());
  }

  Future<List<Item>> getItems() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query('items');
    return List.generate(maps.length, (i) => Item.fromMap(maps[i]));
  }

  Future<List<Item>> getItemsByCategory(int categoryId) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'items',
      where: 'categoryId = ?',
      whereArgs: [categoryId],
    );
    return List.generate(maps.length, (i) => Item.fromMap(maps[i]));
  }

  Future<int> updateItem(Item item) async {
    final db = await database;
    return await db.update(
      'items',
      item.toMap(),
      where: 'id = ?',
      whereArgs: [item.id],
    );
  }

  Future<int> deleteItem(int id) async {
    final db = await database;
    return await db.delete(
      'items',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Billing operations
  Future<int> insertBilling(Billing billing) async {
    final db = await database;
    return await db.insert('billings', billing.toMap());
  }

  Future<List<Billing>> getBillings() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query('billings', orderBy: 'dateTime DESC');
    return List.generate(maps.length, (i) => Billing.fromMap(maps[i]));
  }

  Future<Billing?> getBilling(int id) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'billings',
      where: 'id = ?',
      whereArgs: [id],
    );
    if (maps.isEmpty) return null;
    return Billing.fromMap(maps.first);
  }

  // Billing Item operations
  Future<int> insertBillingItem(BillingItem item) async {
    final db = await database;
    return await db.insert('billing_items', item.toMap());
  }

  Future<List<BillingItem>> getBillingItems(int billingId) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'billing_items',
      where: 'billingId = ?',
      whereArgs: [billingId],
    );
    return List.generate(maps.length, (i) => BillingItem.fromMap(maps[i]));
  }

  Future<double> getTotalIncome() async {
    final db = await database;
    final result = await db.rawQuery('SELECT SUM(finalTotal) as total FROM billings');
    if (result.isEmpty || result.first['total'] == null) {
      return 0.0;
    }
    return (result.first['total'] as num).toDouble();
  }

  Future<void> close() async {
    final db = await database;
    await db.close();
  }
}
