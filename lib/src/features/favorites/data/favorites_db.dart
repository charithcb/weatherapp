import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

import 'favorite_city_model.dart';

class FavoritesDatabase {
  static final FavoritesDatabase instance = FavoritesDatabase._init();
  static Database? _database;

  FavoritesDatabase._init();

  Future<Database> get database async {
    if (_database != null) return _database!;

    _database = await _initDB('favorites.db');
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

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE favorites (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        city TEXT NOT NULL
      )
    ''');
  }


  Future<FavoriteCity> insert(FavoriteCity favorite) async {
    final db = await instance.database;
    final id = await db.insert('favorites', favorite.toMap());
    return favorite.copyWith(id: id);
  }

  Future<List<FavoriteCity>> getAll() async {
    final db = await instance.database;
    final result = await db.query('favorites', orderBy: "city ASC");
    return result.map((map) => FavoriteCity.fromMap(map)).toList();
  }

  Future<int> delete(int id) async {
    final db = await instance.database;
    return await db.delete('favorites', where: 'id = ?', whereArgs: [id]);
  }

  Future close() async {
    final db = await instance.database;
    db.close();
  }
}

extension CopyWith on FavoriteCity {
  FavoriteCity copyWith({int? id, String? city}) {
    return FavoriteCity(id: id ?? this.id, city: city ?? this.city);
  }
}
