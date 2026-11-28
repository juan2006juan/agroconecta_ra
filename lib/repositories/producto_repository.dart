import '../database/database_helper.dart';
import '../models/producto.dart';

class ProductoRepository {
  final _helper = DatabaseHelper.instance;
  Future<List<Producto>> listar() async {
    final db = await _helper.database;
    return (await db.query('Producto', orderBy: 'nombre COLLATE NOCASE')).map(Producto.fromMap).toList();
  }
  Future<List<Map<String, Object?>>> categorias() async {
    final db = await _helper.database;
    return db.query('Categoria', orderBy: 'id_categoria');
  }
  Future<void> guardar(Producto producto) async {
    final db = await _helper.database;
    if (producto.id == null) {
      await db.insert('Producto', producto.toMap());
    } else {
      await db.update('Producto', producto.toMap(), where: 'id_producto = ?', whereArgs: [producto.id]);
    }
  }
  Future<void> eliminar(int id) async {
    final db = await _helper.database;
    await db.delete('Producto', where: 'id_producto = ?', whereArgs: [id]);
  }
}
