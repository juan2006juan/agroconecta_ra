# AgroConecta — práctica de aplicaciones móviles

Prototipo académico local para Android. Flutter y Dart. Material 3, SQLite, cámara/galería y ubicación del dispositivo.

## Ejecución

Desde la raíz del proyecto, ejecutar `flutter pub get`, `flutter analyze`, `flutter test`, `flutter devices` y `flutter run -d ID_ANDROID` (sustituir el identificador por el mostrado en flutter devices).

## Alcance

SQLite crea Usuario, Categoria, Producto, Pedido y DetallePedido, con llaves foráneas activas. Usuario y Categoria contienen datos de demostración; Pedido y DetallePedido se reservan para una etapa posterior. El catálogo consulta SQLite y permite registrar, editar y eliminar productos. Las tres imágenes iniciales son ilustraciones originales de demostración; las fotos elegidas se copian al almacenamiento privado de la aplicación. No hay autenticación, pagos, backend ni cifrado de SQLite. El usuario productor inicial es ficticio. El precio se expresa en MXN.

La ubicación se solicita únicamente al pulsar el botón. Android declara permisos de ubicación aproximada y precisa. image_picker delega la cámara a la aplicación de cámara del sistema, por lo que en Android no se declara un permiso CAMERA propio; la galería utiliza el selector del sistema. En iOS se incluyen descripciones de uso, pero el objetivo de prueba es Android. No se almacena ni transmite la ubicación. Se validan campos, precio y existencia, se emplean consultas con argumentos y restricciones SQL, y se pide confirmación para eliminar.

## Evidencias para el reporte

1. pubspec.yaml: dependencias y assets.
2. database_helper.dart: tablas y claves foráneas.
3. producto_repository.dart: insertar, consultar, editar, eliminar.
4. Pantalla Inicio y formulario con fotografía; guardar y comprobar persistencia al reiniciar.
5. Pantalla de inventario: editar y eliminar un registro de prueba.
6. AndroidManifest.xml y ubicacion_service.dart: permisos y acceso a ubicación.
7. Diálogo real de permiso de ubicación y pantalla de coordenadas (preferir ubicación de emulador o evitar divulgar datos personales).
8. Validación de formulario vacío y confirmación de eliminación.
9. Publicar el proyecto en GitHub, copiar el enlace al reporte y agregar portada y coevaluación auténtica.

Las pruebas de dispositivo deben efectuarse antes de afirmar que las funciones operan correctamente. El prototipo no es una aplicación comercial terminada.
