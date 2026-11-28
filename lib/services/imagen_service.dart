import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

class ImagenService {
  Future<String?> seleccionar(ImageSource origen) async {
    final foto = await ImagePicker().pickImage(source: origen, maxWidth: 1200, imageQuality: 85);
    if (foto == null) return null;
    final dir = await getApplicationDocumentsDirectory();
    final fotos = Directory(p.join(dir.path, 'productos'));
    await fotos.create(recursive: true);
    final destino = p.join(fotos.path, '${DateTime.now().microsecondsSinceEpoch}${p.extension(foto.path)}');
    return (await File(foto.path).copy(destino)).path;
  }
}
