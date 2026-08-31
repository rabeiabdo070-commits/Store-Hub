import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import '../model/wishlist_model.dart';

class WishlistRepoDb {
  static const _databaseName = 'wishlist.db';
  static const _tableName = 'wishlist';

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
            price REAL NOT NULL
          )
        ''');
      },
    );
  }

  Future<void> addToWishlist(WishlistModel item) async {
    final db = await _database;

    await db.insert(
      _tableName,
      item.toMap(),
      conflictAlgorithm: ConflictAlgorithm.ignore,
    );
  }

  Future<List<WishlistModel>> getWishlistItems() async {
    final db = await _database;

    final result = await db.query(_tableName);

    return result
        .map((map) => WishlistModel.fromMap(Map<String, dynamic>.from(map)))
        .toList();
  }

  Future<void> removeFromWishlist(int productId) async {
    final db = await _database;

    await db.delete(_tableName, where: 'productId = ?', whereArgs: [productId]);
  }
}
