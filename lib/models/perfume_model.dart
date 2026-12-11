// Clase modelo que representa un perfume dentro del catálogo de Brisa d' Essència.
class Perfume {
  // Identificador único del perfume en la API.
  final int id;
  // Nombre comercial del perfume.
  final String title;
  // Descripción detallada de sus notas aromáticas y características.
  final String description;
  // Precio unitario en dólares.
  final double price;
  // Calificación promedio de los clientes (de 0 a 5).
  final double rating;
  // Marca del perfume (con respaldo por defecto si viene nulo).
  final String brand;
  // URL de la imagen principal del producto.
  final String thumbnail;
  // Cantidad de unidades disponibles en inventario.
  final int stock;

  // Constructor constante con parámetros nombrados obligatorios (null safety).
  const Perfume({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.rating,
    required this.brand,
    required this.thumbnail,
    required this.stock,
  });

  // Constructor factory que transforma un mapa JSON (de la API) en una instancia de Perfume.
  factory Perfume.fromJson(Map<String, dynamic> json) {
    // Retorna el objeto Perfume asignando valores por defecto si algún campo viene nulo.
    return Perfume(
      id: (json['id'] as num?)?.toInt() ?? 0,
      title: json['title'] as String? ?? 'Fragancia sin nombre',
      description: json['description'] as String? ?? 'Sin descripción disponible.',
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      brand: json['brand'] as String? ?? "Brisa d' Essència",
      thumbnail: json['thumbnail'] as String? ?? '',
      stock: (json['stock'] as num?)?.toInt() ?? 0,
    );
  }

  // Método que convierte el objeto Perfume de vuelta a un mapa JSON.
  Map<String, dynamic> toJson() {
    // Retorna el mapa con las claves y valores correspondientes.
    return {
      'id': id,
      'title': title,
      'description': description,
      'price': price,
      'rating': rating,
      'brand': brand,
      'thumbnail': thumbnail,
      'stock': stock,
    };
  }
}