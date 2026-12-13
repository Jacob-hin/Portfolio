/// Inventory Database - singleton wrapper around the app's SQLite database.
/// Owns the 'inventory' table (sku, name, quantity) and exposes CRUD
/// operations to the rest of the app.
///
/// The database file is opened lazily on first access and cached in [_db]
/// the table is created once via 'onCreate' when the file is first opened.
///
/// - [database]     -> returns the open database, initializing on first access
/// - [getDatabase]  -> opens/creates the SQLite file and creates the table
/// - [addItem]      -> inserts a new item (name, quantity)
/// - [getItem]      -> reads all rows and maps them to [Item]
/// - [deleteItem]   -> deletes the row matching the given sku
library;

import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:flutter_inventory/models/inventory_view_model.dart';

class InventoryDatabase {
  // static single instance of database - used across all callers
  static Database? _db;

  // singleton shared instance of class
  static final InventoryDatabase instance = InventoryDatabase._constructor();

  // column/table name constants
  final String _inventoryTableName = "inventory";
  final String _skuColumnName = "sku";
  final String _nameColumnName = "name";
  final String _quantityColumnName = "quantity";

  // private constructor - enforces singleton pattern
  InventoryDatabase._constructor();

  // returns the open database, initializing on first access
  // future calls use cached database
  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await getDatabase();
    return _db!;
  }

  // opens/creates the SQLite database file and creates the inventory table
  // table only created on first access through onCreate
  Future<Database> getDatabase() async {
    // locate directory for database
    final databaseDirPath = await getDatabasesPath();
    // build path for database inside directory
    final databasePath = join(databaseDirPath, "inventory_db.db");
    final database = await openDatabase(
      databasePath,
      version: 1,
      onCreate: (db, version) {
        db.execute('''
          CREATE TABLE $_inventoryTableName (
            $_skuColumnName INTEGER PRIMARY KEY AUTOINCREMENT,
            $_nameColumnName TEXT NOT NULL,
            $_quantityColumnName INTEGER NOT NULL
            )
            ''');
      },
    );
    return database;
  }

  // inserts a new item into the inventory table
  void addItem((String name, int quantity) nameQty) async {
    final db = await database;
    await db.insert(_inventoryTableName, {
      _nameColumnName: nameQty.$1,
      _quantityColumnName: nameQty.$2,
    });
  }

  // reads each row of the inventory table - maps each row to an item
  Future<List<Item>> getItem() async {
    final db = await database;
    // return all rows of the table
    final data = await db.query(_inventoryTableName);
    List<Item> items = data
        .map(
          (e) => Item(
            sku: e[_skuColumnName] as int,
            name: e[_nameColumnName] as String,
            quantity: e[_quantityColumnName] as int,
          ),
        )
        .toList();
    return items;
  }

  // deletes the item with the given sku
  // value is safely escaped to prevent SQL injection
  Future<void> deleteItem(int sku) async {
    final db = await database;
    await db.delete(_inventoryTableName, where: 'sku = ?', whereArgs: [sku]);
  }
}
