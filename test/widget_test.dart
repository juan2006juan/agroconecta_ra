import 'package:flutter_test/flutter_test.dart';
import 'package:agroconecta_ra/models/producto.dart';

void main() {
  test('Producto conserva los campos de SQLite', () {
    final p = Producto.fromMap({'id_producto': 3, 'nombre': 'Maíz', 'descripcion': 'Grano', 'precio': 19, 'stock': 5, 'unidad': 'kg', 'imagen': '', 'id_categoria': 3, 'id_usuario': 1});
    expect(p.id, 3);
    expect(p.toMap()['precio'], 19.0);
    expect(p.toMap()['id_categoria'], 3);
  });
}
