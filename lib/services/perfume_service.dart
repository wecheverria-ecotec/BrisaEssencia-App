// Importa dart:async para reconocer el TimeoutException.
import 'dart:async';
// Importa dart:convert para transformar el texto JSON en mapas y listas de Dart.
import 'dart:convert';

// Importa el paquete http con el alias 'http' para hacer peticiones a internet.
import 'package:http/http.dart' as http;

// Importa el modelo Perfume creado anteriormente.
import '../models/perfume_model.dart';

// Error del catálogo con un mensaje listo para mostrar al usuario.
class CatalogException implements Exception {
  final String message;

  const CatalogException(this.message);

  @override
  String toString() => message;
}

// Clase encargada exclusivamente de comunicarse con la API REST externa.
class PerfumeService {
  // URL constante del endpoint gratuito de perfumes (fragrances) de DummyJSON.
  static const String _baseUrl =
      'https://dummyjson.com/products/category/fragrances';
  static const String _invalidFormat =
      'La respuesta del servidor no tiene el formato esperado.';

  // Cliente HTTP y tiempo máximo de espera; las pruebas pueden reemplazarlos.
  final http.Client _client;
  final Duration timeout;

  PerfumeService({
    http.Client? client,
    this.timeout = const Duration(seconds: 20),
  }) : _client = client ?? http.Client();

  // Método asíncrono que retorna una promesa (Future) con la lista de perfumes.
  Future<List<Perfume>> fetchPerfumes() async {
    final http.Response response;
    try {
      // Envía una petición HTTP GET y espera la respuesta como máximo el tiempo indicado (20 s por defecto).
      response = await _client.get(Uri.parse(_baseUrl)).timeout(timeout);
    } on TimeoutException {
      throw const CatalogException(
        'El servidor tardó demasiado en responder. Inténtalo de nuevo.',
      );
    } on http.ClientException {
      throw const CatalogException(
        'No hay conexión a internet. Revisa tu red e inténtalo de nuevo.',
      );
    }

    // Cualquier código distinto de 200 (404, 500, etc.) se informa con su número.
    if (response.statusCode != 200) {
      throw CatalogException(
        'El catálogo no está disponible en este momento '
        '(código ${response.statusCode}).',
      );
    }

    try {
      // Decodifica el cuerpo y convierte cada elemento de 'products' en un Perfume.
      final Map<String, dynamic> data =
          json.decode(response.body) as Map<String, dynamic>;
      final List<dynamic> productsJson = data['products'] as List<dynamic>;
      return productsJson
          .map((item) => Perfume.fromJson(item as Map<String, dynamic>))
          .toList();
    } on FormatException {
      throw const CatalogException(_invalidFormat);
    } on TypeError {
      // El JSON es válido pero no tiene la estructura esperada.
      throw const CatalogException(_invalidFormat);
    }
  }
}
