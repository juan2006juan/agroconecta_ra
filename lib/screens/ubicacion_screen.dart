import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import '../services/ubicacion_service.dart';

class UbicacionScreen extends StatefulWidget {
  const UbicacionScreen({super.key});
  @override
  State<UbicacionScreen> createState() => _UbicacionScreenState();
}
class _UbicacionScreenState extends State<UbicacionScreen> {
  Position? posicion;
  String? error;
  bool ocupado = false;
  Future<void> consultar() async {
    setState(() { ocupado = true; error = null; posicion = null; });
    try { final p = await UbicacionService().obtener(); if (mounted) setState(() => posicion = p); }
    catch (e) { if (mounted) setState(() => error = e.toString()); }
    finally { if (mounted) setState(() => ocupado = false); }
  }
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(20), children: [
    Container(padding: const EdgeInsets.all(28), decoration: BoxDecoration(color: const Color(0xffe2ecdf), borderRadius: BorderRadius.circular(22)), child: const Icon(Icons.location_on_outlined, size: 100, color: Color(0xff286347))),
    const SizedBox(height: 20), Text('Tu ubicación', style: Theme.of(context).textTheme.headlineSmall),
    const SizedBox(height: 8), const Text('Consulta las coordenadas del dispositivo para identificar un posible punto de entrega. Solo se solicita la ubicación al pulsar el botón; no se almacena ni se envía a un servidor.'),
    const SizedBox(height: 20), FilledButton.icon(onPressed: ocupado ? null : consultar, icon: const Icon(Icons.my_location), label: Text(ocupado ? 'Consultando...' : 'Obtener ubicación')),
    if (ocupado) const Padding(padding: EdgeInsets.all(16), child: Center(child: CircularProgressIndicator())),
    if (error != null) ...[const SizedBox(height: 16), Text(error!, style: TextStyle(color: Theme.of(context).colorScheme.error)), TextButton(onPressed: () => Geolocator.openAppSettings(), child: const Text('Abrir ajustes de la aplicación'))],
    if (posicion != null) ...[const SizedBox(height: 20), Card(child: Padding(padding: const EdgeInsets.all(20), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('Ubicación obtenida', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)), const SizedBox(height: 12),
      Text('Latitud: ${posicion!.latitude.toStringAsFixed(6)}'), Text('Longitud: ${posicion!.longitude.toStringAsFixed(6)}'), Text('Precisión: ${posicion!.accuracy.toStringAsFixed(1)} m'),
    ])))],
  ]);
}
