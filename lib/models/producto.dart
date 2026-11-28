class Producto {
  final int? id;
  final String nombre, descripcion, unidad, imagen;
  final double precio;
  final int stock, categoriaId, usuarioId;
  const Producto({this.id, required this.nombre, required this.descripcion,
    required this.precio, required this.stock, required this.unidad,
    required this.imagen, required this.categoriaId, this.usuarioId = 1});

  factory Producto.fromMap(Map<String, Object?> m) => Producto(
    id: m['id_producto'] as int, nombre: m['nombre'] as String,
    descripcion: m['descripcion'] as String, precio: (m['precio'] as num).toDouble(),
    stock: m['stock'] as int, unidad: m['unidad'] as String,
    imagen: m['imagen'] as String, categoriaId: m['id_categoria'] as int,
    usuarioId: m['id_usuario'] as int);

  Map<String, Object?> toMap() => {
    'nombre': nombre, 'descripcion': descripcion, 'precio': precio,
    'stock': stock, 'unidad': unidad, 'imagen': imagen,
    'id_categoria': categoriaId, 'id_usuario': usuarioId,
  };
}
