import 'dart:io';
import 'package:flutter/material.dart';
import '../models/producto.dart';

class FotoProducto extends StatelessWidget {
  final String ruta;
  final double altura;
  const FotoProducto({super.key, required this.ruta, this.altura = 140});
  @override
  Widget build(BuildContext context) {
    Widget fallback() => Container(color: const Color(0xffe2ecdf), child: const Center(child: Icon(Icons.eco_outlined, size: 44)));
    return SizedBox(height: altura, width: double.infinity, child: ClipRRect(borderRadius: BorderRadius.circular(12), child:
      ruta.isEmpty ? fallback() : ruta.startsWith('assets/')
        ? Image.asset(ruta, fit: BoxFit.cover, errorBuilder: (_, e, s) => fallback())
        : Image.file(File(ruta), fit: BoxFit.cover, errorBuilder: (_, e, s) => fallback())));
  }
}

class ProductoCard extends StatelessWidget {
  final Producto producto;
  const ProductoCard({super.key, required this.producto});
  @override
  Widget build(BuildContext context) => Card(child: Padding(padding: const EdgeInsets.all(10), child: Row(children: [
    SizedBox(width: 105, child: FotoProducto(ruta: producto.imagen, altura: 92)),
    const SizedBox(width: 14),
    Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(producto.nombre, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
      Text(producto.descripcion, maxLines: 2, overflow: TextOverflow.ellipsis),
      Text('\$${producto.precio.toStringAsFixed(2)} / ${producto.unidad}', style: TextStyle(color: Theme.of(context).colorScheme.primary, fontWeight: FontWeight.bold)),
      Text('Existencia: ${producto.stock}', style: Theme.of(context).textTheme.bodySmall),
    ])),
  ])));
}
