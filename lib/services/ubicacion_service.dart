import 'package:geolocator/geolocator.dart';

class UbicacionService {
  Future<Position> obtener() async {
    if (!await Geolocator.isLocationServiceEnabled()) {
      throw Exception('Activa la ubicación del dispositivo.');
    }
    var permiso = await Geolocator.checkPermission();
    if (permiso == LocationPermission.denied) permiso = await Geolocator.requestPermission();
    if (permiso == LocationPermission.deniedForever) {
      throw Exception('Permiso bloqueado. Habilítalo en los ajustes de la aplicación.');
    }
    if (permiso != LocationPermission.whileInUse && permiso != LocationPermission.always) {
      throw Exception('Permiso de ubicación denegado.');
    }
    return Geolocator.getCurrentPosition(locationSettings: const LocationSettings(accuracy: LocationAccuracy.high, timeLimit: Duration(seconds: 20)));
  }
}
