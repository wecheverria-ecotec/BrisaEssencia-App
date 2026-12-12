// Importa dart:convert para transformar el texto JSON en mapas y listas de Dart.
import 'dart:convert';
// Importa el paquete http con el alias 'http' para hacer peticiones a internet.
import 'package:http/http.dart' as http;
// Importa el modelo Perfume creado anteriormente.
import '../models/perfume_model.dart';

// Clase encargada exclusivamente de comunicarse con la API REST externa.
class PerfumeService {
  // URL constante del endpoint gratuito de perfumes (fragrances) de DummyJSON.
  static const String _baseUrl =
      'https://dummyjson.com/products/category/fragrances';

  // Cliente HTTP y tiempo máximo de espera; las pruebas pueden reemplazarlos.
  final http.Client _client;
  final Duration timeout;

  PerfumeService({
    http.Client? client,
    this.timeout = const Duration(seconds: 20),
  }) : _client = client ?? http.Client();

  // Método asíncrono que retorna una promesa (Future) con la lista de perfumes.
  Future<List<Perfume>> fetchPerfumes() async {
    // Convierte la cadena de texto de la URL en un objeto Uri válido para http.
    final Uri uri = Uri.parse(_baseUrl);

    // Envía una petición HTTP GET y espera la respuesta como máximo el tiempo indicado (20 s por defecto).
    final http.Response response = await _client.get(uri).timeout(timeout);

    // Verifica si el servidor respondió con código 200 (OK - petición exitosa).
    if (response.statusCode == 200) {
      // Decodifica el cuerpo de la respuesta (texto JSON) a un mapa dinámico de Dart.
      final Map<String, dynamic> data =
          json.decode(response.body) as Map<String, dynamic>;

      // Extrae la lista contenida en la clave 'products' del JSON.
      final List<dynamic> productsJson = data['products'] as List<dynamic>;

      // Recorre cada elemento del JSON, lo convierte en un objeto Perfume y retorna la lista.
      return productsJson
          .map((item) => Perfume.fromJson(item as Map<String, dynamic>))
          .toList();
    } else {
      // Si el servidor devuelve un código de error (404, 500, etc.), lanza una excepción.
      throw Exception(
        'Error al cargar el catálogo (Código HTTP: ${response.statusCode})',
      );
    }
  }
}