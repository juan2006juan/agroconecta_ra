import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';

class DatabaseHelper {
  DatabaseHelper._();
  static final instance = DatabaseHelper._();
  Future<Database>? _database;
  Future<Database> get database => _database ??= _open();

  Future<Database> _open() async {
    final ruta = p.join(await getDatabasesPath(), 'agroconecta.db');
    return openDatabase(ruta, version: 1,
      onConfigure: (db) async { await db.execute('PRAGMA foreign_keys = ON'); },
      onCreate: (db, version) async {
        await db.execute('''CREATE TABLE Usuario (
          id_usuario INTEGER PRIMARY KEY, nombre TEXT NOT NULL,
          telefono TEXT NOT NULL, tipo_usuario TEXT NOT NULL)''');
        await db.execute('''CREATE TABLE Categoria (
          id_categoria INTEGER PRIMARY KEY, nombre TEXT NOT NULL,
          descripcion TEXT NOT NULL)''');
        await db.execute('''CREATE TABLE Producto (
          id_producto INTEGER PRIMARY KEY AUTOINCREMENT,
          nombre TEXT NOT NULL, descripcion TEXT NOT NULL,
          precio REAL NOT NULL CHECK(precio > 0), stock INTEGER NOT NULL CHECK(stock >= 0),
          unidad TEXT NOT NULL, imagen TEXT NOT NULL,
          id_categoria INTEGER NOT NULL REFERENCES Categoria(id_categoria),
          id_usuario INTEGER NOT NULL REFERENCES Usuario(id_usuario))''');
        await db.execute('''CREATE TABLE Pedido (
          id_pedido INTEGER PRIMARY KEY, id_usuario INTEGER NOT NULL REFERENCES Usuario(id_usuario),
          fecha TEXT NOT NULL, total REAL NOT NULL, estado TEXT NOT NULL)''');
        await db.execute('''CREATE TABLE DetallePedido (
          id_detalle INTEGER PRIMARY KEY, id_pedido INTEGER NOT NULL REFERENCES Pedido(id_pedido),
          id_producto INTEGER NOT NULL REFERENCES Producto(id_producto),
          cantidad INTEGER NOT NULL, precio_unitario REAL NOT NULL, subtotal REAL NOT NULL)''');
        await db.insert('Usuario', {'id_usuario': 1, 'nombre': 'Productor local (demo)', 'telefono': '', 'tipo_usuario': 'productor'});
        for (final c in [(1,'Verduras','Hortalizas frescas'),(2,'Frutas','Frutas de temporada'),(3,'Granos','Granos y semillas')]) {
          await db.insert('Categoria', {'id_categoria': c.$1, 'nombre': c.$2, 'descripcion': c.$3});
        }
        for (final item in [('Tomate rojo', 28.0, 20, 1, 'tomate'),('Aguacate', 65.0, 12, 2, 'aguacate'),('Maíz amarillo', 19.0, 40, 3, 'maiz')]) {
          await db.insert('Producto', {'nombre': item.$1, 'descripcion': 'Producto de demostración', 'precio': item.$2, 'stock': item.$3, 'unidad': 'kg', 'imagen': 'assets/images/${item.$5}.png', 'id_categoria': item.$4, 'id_usuario': 1});
        }
      });
  }
}
