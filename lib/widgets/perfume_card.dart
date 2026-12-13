
// Importa los widgets básicos de Flutter.
import 'package:material_ui/material_ui.dart';
// Importa el modelo Perfume.
import '../models/perfume_model.dart';

// Widget reutilizable que representa visualmente un perfume en el catálogo.
class PerfumeCard extends StatelessWidget {
  // Datos del perfume a mostrar en la tarjeta.
  final Perfume perfume;
  // Indica si el perfume está marcado como favorito.
  final bool isFavorite;
  // Función que se ejecuta al tocar la tarjeta (para ir al detalle).
  final VoidCallback onTap;
  // Función que se ejecuta al tocar el ícono de corazón.
  final VoidCallback onToggleFavorite;

  // Constructor con parámetros requeridos.
  const PerfumeCard({
    super.key,
    required this.perfume,
    required this.isFavorite,
    required this.onTap,
    required this.onToggleFavorite,
  });

  @override
  Widget build(BuildContext context) {
    // Obtiene el color primario activo (verde oliva en claro, salvia en oscuro).
    final Color accentColor = Theme.of(context).colorScheme.primary;

    // Card con bordes redondeados y sombra sutil.
    return Card(
      elevation: 3,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),

      // InkWell añade el efecto táctil al presionar la tarjeta.
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Expanded permite que la imagen ocupe la parte superior disponible.
            Expanded(
              child: Stack(
                children: [
                  // Contenedor blanco para encuadrar la botella completa.
                  Positioned.fill(
                    child: Container(
                      color: Colors.white,
                      padding: const EdgeInsets.all(14),
                      child: Image.network(
                        perfume.thumbnail,
                        fit: BoxFit.contain,

                        // Muestra un ícono de respaldo si la imagen falla.
                        errorBuilder: (_, _, _) => Center(
                          child: Icon(
                            Icons.spa,
                            size: 48,
                            color: accentColor,
                          ),
                        ),
                      ),
                    ),
                  ),

                  // Botón flotante de favorito en la esquina superior derecha.
                  Positioned(
                    top: 6,
                    right: 6,
                    child: CircleAvatar(
                      radius: 16,
                      backgroundColor: Colors.black54,
                      child: IconButton(
                        padding: EdgeInsets.zero,
                        iconSize: 18,
                        onPressed: onToggleFavorite,
                        icon: Icon(
                          isFavorite
                              ? Icons.favorite
                              : Icons.favorite_border,
                          color: isFavorite
                              ? Colors.redAccent
                              : Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Sección inferior con marca, nombre y precio del perfume.
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Nombre de la marca en mayúsculas.
                  Text(
                    perfume.brand.toUpperCase(),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: accentColor,
                      letterSpacing: 1.0,
                    ),
                  ),

                  const SizedBox(height: 4),

                  // Espacio uniforme para mostrar nombres largos.
                  SizedBox(
                    height: 54,
                    child: Align(
                      alignment: Alignment.topLeft,
                      child: Text(
                        perfume.title,
                        maxLines: 3,
                        softWrap: true,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 14,
                          height: 1.25,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 6),

                  // Fila con el precio y la calificación con estrella.
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Precio formateado con 2 decimales.
                      Text(
                        '\$${perfume.price.toStringAsFixed(2)}',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                          color: accentColor,
                        ),
                      ),

                      // Calificación numérica con ícono de estrella.
                      Row(
                        children: [
                          const Icon(
                            Icons.star,
                            size: 14,
                            color: Colors.amber,
                          ),
                          const SizedBox(width: 2),
                          Text(
                            perfume.rating.toStringAsFixed(1),
                            style: const TextStyle(fontSize: 12),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
