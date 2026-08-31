class DatabaseQueries {
  static const String dbName = 'store_hub.db';
  static const int dbVersion = 1;

  // Tables
  static const String cartTable = 'cart';
  static const String wishlistTable = 'wishlist';

  // Create Cart Table
  static const String createCartTable =
      '''
    CREATE TABLE $cartTable (
      id INTEGER PRIMARY KEY,
      title TEXT NOT NULL,
      price REAL NOT NULL,
      image TEXT NOT NULL,
      quantity INTEGER NOT NULL
    )
  ''';

  // Create Wishlist Table
  static const String createWishlistTable =
      '''
    CREATE TABLE $wishlistTable (
      id INTEGER PRIMARY KEY,
      title TEXT NOT NULL,
      price REAL NOT NULL,
      image TEXT NOT NULL
    )
  ''';
}
