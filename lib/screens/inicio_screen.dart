import 'package:flutter/material.dart';
import '../models/producto.dart';
import '../widgets/producto_card.dart';

class InicioScreen extends StatefulWidget {
  final List<Producto> productos;
  final List<Map<String, Object?>> categorias;
  const InicioScreen({super.key, required this.productos, required this.categorias});
  @override
  State<InicioScreen> createState() => _InicioScreenState();
}
class _InicioScreenState extends State<InicioScreen> {
  String consulta = '';
  int? categoria;
  @override
  Widget build(BuildContext context) {
    final filtrados = widget.productos.where((p) => (categoria == null || p.categoriaId == categoria) && p.nombre.toLowerCase().contains(consulta.toLowerCase())).toList();
    return ListView(padding: const EdgeInsets.all(18), children: [
      Container(padding: const EdgeInsets.all(22), decoration: BoxDecoration(color: const Color(0xff24563c), borderRadius: BorderRadius.circular(20)), child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Icon(Icons.eco, color: Color(0xffc5e2a9), size: 32), SizedBox(height: 10),
        Text('Del campo a tu mesa', style: TextStyle(color: Colors.white, fontSize: 25, fontWeight: FontWeight.bold)),
        SizedBox(height: 6), Text('Explora productos de nuestra comunidad agrícola.', style: TextStyle(color: Colors.white70)),
      ])),
      const SizedBox(height: 20),
      TextField(onChanged: (v) => setState(() => consulta = v), decoration: const InputDecoration(prefixIcon: Icon(Icons.search), hintText: 'Buscar productos')),
      const SizedBox(height: 15),
      Wrap(spacing: 8, children: [ChoiceChip(label: const Text('Todos'), selected: categoria == null, onSelected: (_) => setState(() => categoria = null)), ...widget.categorias.map((c) => ChoiceChip(label: Text(c['nombre'] as String), selected: categoria == c['id_categoria'], onSelected: (_) => setState(() => categoria = c['id_categoria'] as int)))]),
      const SizedBox(height: 20), Text('Productos disponibles', style: Theme.of(context).textTheme.titleLarge), const SizedBox(height: 8),
      Text('${filtrados.length} productos · Catálogo local'), const SizedBox(height: 12),
      if (filtrados.isEmpty) const Text('No se encontraron productos.'),
      ...filtrados.map((p) => Padding(padding: const EdgeInsets.only(bottom: 10), child: ProductoCard(producto: p))),
    ]);
  }
}
