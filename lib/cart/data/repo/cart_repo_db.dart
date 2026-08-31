import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import '../model/cart_model.dart';

class CartRepoDb {
  static const _databaseName = 'store_hub.db';
  static const _tableName = 'cart';
  Future<Database> get _database async {
    final databasePath = await getDatabasesPath();
    return openDatabase(
      join(databasePath, _databaseName),
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
    CREATE TABLE $_tableName(
    productId INTEGER PRIMARY KEY,
    title TEXT NOT NULL,
    thumbnail TEXT NOT NULL,
     price REAL NOT NULL,
    quantity INTEGER NOT NULL
    )
   ''');
      },
    );
  }

  Future<void> addToCart(CartModel item) async {
    final db = await _database;
    final existingItem = await db.query(
      _tableName,
      where: 'productId=?',
      whereArgs: [item.productId],
    );
    if (existingItem.isNotEmpty) {
      final oldQuantity = existingItem.first['quantity'] as int;
      await db.update(
        _tableName,
        {'quantity': oldQuantity + item.quantity},
        where: 'productId=?',
        whereArgs: [item.productId],
      );
    } else {
      await db.insert(_tableName, item.toMap());
    }
  }
  Future<List<CartModel>> getCartItems() async {
    final db = await _database;

    final result = await db.query(_tableName);

return result
    .map((map) => CartModel.fromMap(Map<String, dynamic>.from(map)))
    .toList();  }

  Future<void> updateQuantity({
    required int productId,
    required int quantity,
  }) async {
    final db = await _database;

    if (quantity <= 0) {
      await deleteItem(productId);
      return;
    }

    await db.update(
      _tableName,
      {'quantity': quantity},
      where: 'productId = ?',
      whereArgs: [productId],
    );
  }

  Future<void> deleteItem(int productId) async {
    final db = await _database;

    await db.delete(
      _tableName,
      where: 'productId = ?',
      whereArgs: [productId],
    );
  }

  Future<void> clearCart() async {
    final db = await _database;
    await db.delete(_tableName);
  }
}
