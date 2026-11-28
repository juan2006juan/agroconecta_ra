import 'package:flutter/material.dart';
import '../models/producto.dart';
import '../widgets/producto_card.dart';

class ProductosScreen extends StatelessWidget {
  final List<Producto> productos;
  final VoidCallback nuevo;
  final void Function(Producto) editar, eliminar;
  const ProductosScreen({super.key, required this.productos, required this.nuevo, required this.editar, required this.eliminar});
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(18), children: [
    Text('Inventario local', style: Theme.of(context).textTheme.headlineSmall),
    const Text('Administra las publicaciones guardadas en el dispositivo.'), const SizedBox(height: 16),
    FilledButton.icon(onPressed: nuevo, icon: const Icon(Icons.add), label: const Text('Registrar producto')),
    const SizedBox(height: 18),
    if (productos.isEmpty) const Text('No hay productos registrados.'),
    ...productos.map((p) => Padding(padding: const EdgeInsets.only(bottom: 14), child: Column(children: [
      ProductoCard(producto: p), Row(mainAxisAlignment: MainAxisAlignment.end, children: [
        TextButton.icon(onPressed: () => editar(p), icon: const Icon(Icons.edit_outlined), label: const Text('Editar')),
        TextButton.icon(onPressed: () => eliminar(p), icon: const Icon(Icons.delete_outline), label: const Text('Eliminar')),
      ]), const Divider(),
    ]))),
  ]);
}
