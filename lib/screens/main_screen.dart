import 'package:flutter/material.dart';
import '../models/producto.dart';
import '../repositories/producto_repository.dart';
import 'inicio_screen.dart';
import 'productos_screen.dart';
import 'producto_form_screen.dart';
import 'ubicacion_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});
  @override
  State<MainScreen> createState() => _MainScreenState();
}
class _MainScreenState extends State<MainScreen> {
  final repo = ProductoRepository();
  List<Producto> productos = [];
  List<Map<String, Object?>> categorias = [];
  bool cargando = true;
  String? error;
  int indice = 0;
  @override
  void initState() { super.initState(); cargar(); }
  Future<void> cargar() async {
    setState(() { cargando = true; error = null; });
    try { final p = await repo.listar(); final c = await repo.categorias(); if (mounted) setState(() { productos = p; categorias = c; }); }
    catch (e) { if (mounted) setState(() => error = e.toString()); }
    finally { if (mounted) setState(() => cargando = false); }
  }
  Future<void> formulario([Producto? producto]) async {
    final ok = await Navigator.push<bool>(context, MaterialPageRoute(builder: (_) => ProductoFormScreen(producto: producto, categorias: categorias, repository: repo)));
    if (ok == true && mounted) { await cargar(); if (mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Producto guardado en SQLite'))); }
  }
  Future<void> eliminar(Producto p) async {
    final ok = await showDialog<bool>(context: context, builder: (ctx) => AlertDialog(title: const Text('Eliminar producto'), content: Text('¿Eliminar ${p.nombre} del inventario?'), actions: [TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancelar')), FilledButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Eliminar'))]));
    if (ok != true || !mounted) return;
    try { await repo.eliminar(p.id!); if (mounted) await cargar(); }
    catch (e) { if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('No se pudo eliminar: $e'))); }
  }
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Row(children: [Icon(Icons.eco, color: Color(0xff286347)), SizedBox(width: 8), Text('AgroConecta', style: TextStyle(fontWeight: FontWeight.bold))])),
    body: cargando ? const Center(child: CircularProgressIndicator()) : error != null ? Center(child: Padding(padding: const EdgeInsets.all(20), child: Column(mainAxisSize: MainAxisSize.min, children: [Text('Error al abrir SQLite: $error'), TextButton(onPressed: cargar, child: const Text('Reintentar'))]))) : IndexedStack(index: indice, children: [InicioScreen(productos: productos, categorias: categorias), ProductosScreen(productos: productos, nuevo: () => formulario(), editar: (p) => formulario(p), eliminar: eliminar), const UbicacionScreen()]),
    bottomNavigationBar: NavigationBar(selectedIndex: indice, onDestinationSelected: (i) => setState(() => indice = i), destinations: const [NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Inicio'), NavigationDestination(icon: Icon(Icons.inventory_2_outlined), label: 'Productos'), NavigationDestination(icon: Icon(Icons.location_on_outlined), label: 'Ubicación')]),
  );
}
