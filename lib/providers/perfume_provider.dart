
// Librería para convertir los datos a formato JSON.
import 'dart:convert';

// Importa foundation.dart para poder extender de ChangeNotifier.
import 'package:flutter/foundation.dart';
// Importa shared_preferences para guardar datos de forma permanente en el dispositivo.
import 'package:shared_preferences/shared_preferences.dart';
// Importa el modelo Perfume.
import '../models/perfume_model.dart';
// Importa los criterios de orden del catálogo.
import '../models/sort_option.dart';
// Importa el modelo de reservas.
import '../models/reservation_model.dart';
// Importa el servicio de red para consumir la API.
import '../services/perfume_service.dart';

// Clase Provider que administra el estado global de la app y notifica cambios a la interfaz.
class PerfumeProvider extends ChangeNotifier {
  // Instancia privada del servicio que consulta la API.
  final PerfumeService _service;

  // Recibe un servicio opcional para poder probar el provider sin conexión real.
  PerfumeProvider({PerfumeService? service})
    : _service = service ?? PerfumeService();

  // Clave constante para guardar la lista de IDs favoritos en almacenamiento local.
  static const String _favoritesKey = 'brisa_favorite_ids';
  // Clave constante para guardar la preferencia de modo oscuro en almacenamiento local.
  static const String _darkModeKey = 'brisa_dark_mode';
  // Clave para guardar las reservas en almacenamiento local.
  static const String _reservationsKey = 'brisa_reservations';

  // Lista interna de reservas realizadas por el usuario.
  List<Reservation> _reservations = [];

  // Lista interna con todos los perfumes traídos de la API.
  List<Perfume> _perfumes = [];
  // Conjunto (Set) de IDs de perfumes marcados como favoritos para búsquedas rápidas.
  Set<int> _favoriteIds = {};
  // Bandera que indica si la app está cargando datos desde internet.
  bool _isLoading = false;
  // Mensaje de error en caso de que falle la petición HTTP (null si no hay error).
  String? _errorMessage;
  // Texto escrito por el usuario en la barra de búsqueda.
  String _searchQuery = '';
  // Criterio de orden elegido en el selector del catálogo.
  SortOption _sortOption = SortOption.relevance;
  // Bandera que indica si el tema oscuro está activado (componente de investigación).
  bool _isDarkMode = false;

  // Getter público que expone el estado de carga.
  bool get isLoading => _isLoading;
  // Getter público que expone el mensaje de error actual.
  String? get errorMessage => _errorMessage;
  // Getter público que indica si el modo oscuro está activo.
  bool get isDarkMode => _isDarkMode;
  // Getter público que devuelve la cantidad total de favoritos.
  int get favoritesCount => _favoriteIds.length;
  // Getter público con el criterio de orden actual.
  SortOption get sortOption => _sortOption;

  // Getter público que devuelve las reservas almacenadas.
  List<Reservation> get reservations =>
      List.unmodifiable(_reservations);

  // Getter que devuelve los perfumes filtrados por el buscador y ordenados según el selector.
  List<Perfume> get filteredPerfumes {
    // Si no hay texto de búsqueda, ordena la lista completa.
    if (_searchQuery.trim().isEmpty) return sortPerfumes(_perfumes, _sortOption);
    // Convierte la búsqueda a minúsculas para comparar sin importar mayúsculas.
    final String query = _searchQuery.toLowerCase();
    // Filtra por nombre del perfume o por marca.
    final List<Perfume> matches = _perfumes.where((perfume) {
      return perfume.title.toLowerCase().contains(query) ||
          perfume.brand.toLowerCase().contains(query);
    }).toList();
    return sortPerfumes(matches, _sortOption);
  }

  // Getter que devuelve únicamente los objetos Perfume que están en el conjunto de favoritos.
  List<Perfume> get favoritePerfumes {
    return _perfumes.where((p) => _favoriteIds.contains(p.id)).toList();
  }

  // Método inicial que carga las preferencias locales y luego descarga el catálogo.
  Future<void> initApp() async {
    // Primero lee favoritos, modo oscuro y reservas guardadas en el dispositivo.
    await _loadLocalPreferences();
    // Después consulta la API REST para llenar el catálogo.
    await loadPerfumes();
  }

  // Carga los datos guardados en SharedPreferences al abrir la aplicación.
  Future<void> _loadLocalPreferences() async {
    // Obtiene la instancia del almacenamiento local del dispositivo.
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    // Lee la lista de IDs guardados como texto (o lista vacía si es la primera vez).
    final List<String> savedIds = prefs.getStringList(_favoritesKey) ?? [];
    // Convierte cada texto a entero y lo guarda en el Set de favoritos.
    _favoriteIds = savedIds.map(int.parse).toSet();
    // Lee la preferencia del tema oscuro (por defecto false = tema claro).
    _isDarkMode = prefs.getBool(_darkModeKey) ?? false;

    // Recupera las reservas guardadas en el dispositivo.
    final String? savedReservations =
        prefs.getString(_reservationsKey);

    if (savedReservations != null) {
      try {
        final List<dynamic> decoded =
            jsonDecode(savedReservations);

        // Convierte los datos JSON en objetos Reservation.
        _reservations = decoded
            .map((item) => Reservation.fromJson(
                  item as Map<String, dynamic>,
                ))
            .toList();
      } catch (e) {
        debugPrint('Error al recuperar las reservas: $e');
      }
    }

    // Avisa a los widgets que las preferencias ya fueron cargadas.
    notifyListeners();
  }

  // Consulta la API de perfumes manejando estados de carga y error (Requisito R5).
  Future<void> loadPerfumes() async {
    // Activa el indicador de carga y limpia cualquier error previo.
    _isLoading = true;
    _errorMessage = null;
    // Notifica a la pantalla para mostrar el CircularProgressIndicator.
    notifyListeners();

    try {
      // Espera la respuesta del servicio HTTP.
      _perfumes = await _service.fetchPerfumes();
    } on CatalogException catch (e) {
      // El servicio ya entrega un mensaje claro según el tipo de fallo.
      _errorMessage = e.message;
    } catch (_) {
      // Cualquier otro fallo se muestra sin detalles técnicos.
      _errorMessage = 'Ocurrió un error inesperado al cargar el catálogo.';
    } finally {
      // Siempre desactiva el indicador de carga al terminar (haya éxito o error).
      _isLoading = false;
      // Notifica a la pantalla para dibujar los resultados o el error.
      notifyListeners();
    }
  }

  // Actualiza el texto del buscador y refresca la lista filtrada.
  void updateSearchQuery(String value) {
    _searchQuery = value;
    notifyListeners();
  }

  // Cambia el criterio de orden y refresca la cuadrícula.
  void updateSortOption(SortOption option) {
    _sortOption = option;
    notifyListeners();
  }

  // Verifica si un perfume específico (por su ID) está marcado como favorito.
  bool isFavorite(int perfumeId) => _favoriteIds.contains(perfumeId);

  // Agrega o quita un perfume de favoritos y guarda el cambio en SharedPreferences (Requisito R6).
  Future<void> toggleFavorite(int perfumeId) async {
    // Si ya es favorito, lo elimina; si no, lo agrega.
    if (_favoriteIds.contains(perfumeId)) {
      _favoriteIds.remove(perfumeId);
    } else {
      _favoriteIds.add(perfumeId);
    }
    // Actualiza la interfaz inmediatamente.
    notifyListeners();

    // Persiste la nueva lista de IDs en el almacenamiento local del dispositivo.
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final List<String> idsAsText =
        _favoriteIds.map((id) => id.toString()).toList();
    await prefs.setStringList(_favoritesKey, idsAsText);
  }

  // Cambia entre tema claro y oscuro y guarda la elección para recordarla al reabrir la app.
  Future<void> toggleTheme(bool value) async {
    // Actualiza el estado del tema.
    _isDarkMode = value;
    // Redibuja MaterialApp con el nuevo tema.
    notifyListeners();

    // Guarda el valor booleano en SharedPreferences.
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_darkModeKey, _isDarkMode);
  }

  // Guarda una nueva reserva en el almacenamiento local.
  Future<void> addReservation(Reservation reservation) async {
    final SharedPreferences prefs =
        await SharedPreferences.getInstance();

    // Agrega la nueva reserva al inicio del historial.
    final updatedReservations = [reservation, ..._reservations];

    // Convierte la lista de reservas a formato JSON.
    final String reservationsJson = jsonEncode(
      updatedReservations.map((r) => r.toJson()).toList(),
    );

    // Guarda las reservas en SharedPreferences.
    final bool saved = await prefs.setString(
      _reservationsKey,
      reservationsJson,
    );

    // Verifica que la reserva se haya guardado correctamente.
    if (!saved) {
      throw Exception('No se pudo guardar la reserva.');
    }

    // Actualiza la lista interna de reservas.
    _reservations = updatedReservations;

    // Notifica los cambios a la interfaz.
    notifyListeners();
  }
}
