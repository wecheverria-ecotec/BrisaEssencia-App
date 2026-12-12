// Importa Material Design de Flutter.
import 'package:material_ui/material_ui.dart';
// Importa Provider para obtener la lista de perfumes favoritos.
import 'package:provider/provider.dart';
// Importa el provider global.
import '../providers/perfume_provider.dart';
// Importa la pantalla de detalle para navegar al tocar un favorito.
import 'perfume_detail_screen.dart';

// Pantalla adicional que muestra los perfumes guardados en SharedPreferences (R1 y R6).
class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Escucha los cambios en la lista de favoritos del provider.
    final PerfumeProvider provider = context.watch<PerfumeProvider>();
    final favorites = provider.favoritePerfumes;
    final Color primaryColor = Theme.of(context).colorScheme.primary;

    return Scaffold(
      appBar: AppBar(title: const Text('Mis Fragancias Favoritas')),
      // Si no hay favoritos guardados, muestra un mensaje; si hay, usa ListView.builder.
      body: favorites.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.favorite_border, size: 64, color: primaryColor),
                    const SizedBox(height: 12),
                    const Text(
                      'Aún no tienes perfumes favoritos.\nToca el corazón en cualquier fragancia para guardarla.',
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: favorites.length,
              itemBuilder: (context, index) {
                final perfume = favorites[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: ListTile(
                    // Miniatura circular de la imagen del perfume.
                    leading: CircleAvatar(
                      backgroundImage: NetworkImage(perfume.thumbnail),
                    ),
                    title: Text(
                      perfume.title,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(
                      '${perfume.brand} • \$${perfume.price.toStringAsFixed(2)}',
                    ),
                    // Botón para eliminar directamente de favoritos.
                    trailing: IconButton(
                      icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
                      onPressed: () => provider.toggleFavorite(perfume.id),
                    ),
                    // Al tocar el elemento, navega a su pantalla de detalle.
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => PerfumeDetailScreen(perfume: perfume),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
    );
  }
}