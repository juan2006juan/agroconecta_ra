import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../models/producto.dart';
import '../repositories/producto_repository.dart';
import '../services/imagen_service.dart';
import '../widgets/producto_card.dart';

class ProductoFormScreen extends StatefulWidget {
  final Producto? producto;
  final List<Map<String, Object?>> categorias;
  final ProductoRepository repository;
  const ProductoFormScreen({super.key, this.producto, required this.categorias, required this.repository});
  @override
  State<ProductoFormScreen> createState() => _ProductoFormScreenState();
}
class _ProductoFormScreenState extends State<ProductoFormScreen> {
  final _form = GlobalKey<FormState>();
  late final TextEditingController nombre, descripcion, precio, stock, unidad;
  late int categoria;
  late String imagen;
  bool ocupado = false;
  @override
  void initState() {
    super.initState(); final p = widget.producto;
    nombre = TextEditingController(text: p?.nombre ?? '');
    descripcion = TextEditingController(text: p?.descripcion ?? '');
    precio = TextEditingController(text: p?.precio.toString() ?? '');
    stock = TextEditingController(text: p?.stock.toString() ?? '');
    unidad = TextEditingController(text: p?.unidad ?? 'kg');
    categoria = p?.categoriaId ?? widget.categorias.first['id_categoria'] as int;
    imagen = p?.imagen ?? '';
  }
  @override
  void dispose() { for (final c in [nombre, descripcion, precio, stock, unidad]) { c.dispose(); } super.dispose(); }
  void aviso(String mensaje) { if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(mensaje))); }
  Future<void> foto(ImageSource origen) async {
    setState(() => ocupado = true);
    try { final ruta = await ImagenService().seleccionar(origen); if (mounted && ruta != null) setState(() => imagen = ruta); }
    catch (e) { aviso('No se pudo obtener la imagen: $e'); }
    finally { if (mounted) setState(() => ocupado = false); }
  }
  Future<void> guardar() async {
    if (!_form.currentState!.validate()) return;
    setState(() => ocupado = true);
    try {
      await widget.repository.guardar(Producto(id: widget.producto?.id, nombre: nombre.text.trim(), descripcion: descripcion.text.trim(), precio: double.parse(precio.text.replaceAll(',', '.')), stock: int.parse(stock.text), unidad: unidad.text.trim(), imagen: imagen, categoriaId: categoria, usuarioId: widget.producto?.usuarioId ?? 1));
      if (mounted) Navigator.pop(context, true);
    } catch (e) { aviso('No se pudo guardar: $e'); }
    finally { if (mounted) setState(() => ocupado = false); }
  }
  Widget campo(TextEditingController c, String titulo, {TextInputType? teclado, String? Function(String?)? validar}) => Padding(padding: const EdgeInsets.only(bottom: 14), child: TextFormField(controller: c, decoration: InputDecoration(labelText: titulo), keyboardType: teclado, validator: validar ?? (v) => v == null || v.trim().isEmpty ? 'Campo obligatorio' : null));
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: Text(widget.producto == null ? 'Registrar producto' : 'Editar producto')), body: Form(key: _form, child: ListView(padding: const EdgeInsets.all(18), children: [
    FotoProducto(ruta: imagen, altura: 180), const SizedBox(height: 10),
    Wrap(spacing: 10, children: [OutlinedButton.icon(onPressed: ocupado ? null : () => foto(ImageSource.camera), icon: const Icon(Icons.camera_alt_outlined), label: const Text('Cámara')), OutlinedButton.icon(onPressed: ocupado ? null : () => foto(ImageSource.gallery), icon: const Icon(Icons.photo_library_outlined), label: const Text('Galería'))]),
    const SizedBox(height: 18), campo(nombre, 'Nombre'), campo(descripcion, 'Descripción'),
    campo(precio, 'Precio (MXN)', teclado: const TextInputType.numberWithOptions(decimal: true), validar: (v) { final n = double.tryParse((v ?? '').replaceAll(',', '.')); return n == null || !n.isFinite || n <= 0 ? 'Introduce un precio mayor que cero' : null; }),
    campo(stock, 'Existencia', teclado: TextInputType.number, validar: (v) { final n = int.tryParse(v ?? ''); return n == null || n < 0 ? 'Introduce un entero no negativo' : null; }),
    campo(unidad, 'Unidad de venta'),
    DropdownButtonFormField<int>(initialValue: categoria, decoration: const InputDecoration(labelText: 'Categoría'), items: widget.categorias.map((c) => DropdownMenuItem(value: c['id_categoria'] as int, child: Text(c['nombre'] as String))).toList(), onChanged: ocupado ? null : (v) { if (v != null) setState(() => categoria = v); }),
    const SizedBox(height: 22), FilledButton.icon(onPressed: ocupado ? null : guardar, icon: const Icon(Icons.save_outlined), label: Text(ocupado ? 'Procesando...' : 'Guardar producto')),
  ])));
}
