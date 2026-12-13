// Importa Material Design de Flutter.
import 'package:material_ui/material_ui.dart';
// Importa Provider para marcar/desmarcar favoritos desde el detalle.
import 'package:provider/provider.dart';
// Importa el modelo Perfume.
import '../models/perfume_model.dart';
// Importa el provider global.
import '../providers/perfume_provider.dart';
// Importa el formulario para reservar directamente este perfume.
import 'order_form_screen.dart';

// Pantalla de detalle que recibe un objeto Perfume desde el catálogo (Requisito R1).
class PerfumeDetailScreen extends StatelessWidget {
  // Perfume seleccionado por el usuario.
  final Perfume perfume;

  const PerfumeDetailScreen({super.key, required this.perfume});

  @override
  Widget build(BuildContext context) {
    // Escucha el provider para saber en tiempo real si este perfume es favorito.
    final PerfumeProvider provider = context.watch<PerfumeProvider>();
    final bool isFav = provider.isFavorite(perfume.id);
    final Color primaryColor = Theme.of(context).colorScheme.primary;

    return Scaffold(
      appBar: AppBar(
        title: Text(perfume.brand),
        actions: [
          // Botón de corazón para guardar o quitar de favoritos (persistente).
          IconButton(
            onPressed: () => provider.toggleFavorite(perfume.id),
            icon: Icon(
              isFav ? Icons.favorite : Icons.favorite_border,
              color: isFav ? Colors.redAccent : Colors.white,
            ),
          ),
        ],
      ),
      // Centra el contenido en pantallas anchas y evita desbordamientos en móvil.
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Contenedor blanco con margen interno para mostrar la botella completa.
                Container(
                  height: 280,
                  width: double.infinity,
                  color: Colors.white,
                  padding: const EdgeInsets.all(20),
                  child: Image.network(
                    perfume.thumbnail,
                    fit: BoxFit.contain,
                    errorBuilder: (_, _, _) => Center(
                      child: Icon(Icons.spa, size: 80, color: primaryColor),
                    ),
                  ),
                ),
                // Contenedor con la información detallada del producto.
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Etiqueta de marca y disponibilidad en stock.
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            perfume.brand.toUpperCase(),
                            style: TextStyle(
                              color: primaryColor,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1.2,
                            ),
                          ),
                          Chip(label: Text('Stock: ${perfume.stock}')),
                        ],
                      ),
                      const SizedBox(height: 8),
                      // Título completo del perfume.
                      Text(
                        perfume.title,
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      const SizedBox(height: 12),
                      // Precio destacado y calificación con estrella.
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '\$${perfume.price.toStringAsFixed(2)}',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w900,
                              color: primaryColor,
                            ),
                          ),
                          Row(
                            children: [
                              const Icon(Icons.star, color: Colors.amber),
                              const SizedBox(width: 4),
                              Text(
                                '${perfume.rating.toStringAsFixed(1)} / 5.0',
                                style: const TextStyle(fontWeight: FontWeight.w600),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const Divider(height: 32),
                      // Encabezado y descripción de la fragancia.
                      const Text(
                        'Descripción de la fragancia',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        perfume.description,
                        style: const TextStyle(fontSize: 15, height: 1.5),
                      ),
                      const SizedBox(height: 28),
                      // Botón de ancho completo para reservar esta fragancia.
                      SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: ElevatedButton.icon(
                          icon: const Icon(Icons.shopping_bag),
                          label: const Text('Solicitar / Reservar este perfume'),
                          onPressed: () {
                            // Pasa el nombre y el stock del perfume al formulario de reserva.
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => OrderFormScreen(
                                  initialPerfumeName: perfume.title,
                                  availableStock: perfume.stock,
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
