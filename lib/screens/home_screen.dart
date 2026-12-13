
// Importa Material Design de Flutter.
import 'package:material_ui/material_ui.dart';
// Importa Provider para leer y escuchar el estado de PerfumeProvider.
import 'package:provider/provider.dart';
// Importa el provider de perfumes.
import '../providers/perfume_provider.dart';
// Importa la tarjeta reutilizable de perfume.
import '../widgets/perfume_card.dart';
// Importa el selector de orden del catálogo.
import '../widgets/sort_selector.dart';
// Importa las demás pantallas para la navegación.
import 'favorites_screen.dart';
import 'order_form_screen.dart';
import 'perfume_detail_screen.dart';
// Importa la pantalla del historial de reservas.
import 'reservations_screen.dart';

// Pantalla principal que muestra el catálogo de perfumes de Brisa d' Essència.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Escucha los cambios en PerfumeProvider para redibujar la pantalla automáticamente.
    final PerfumeProvider provider = context.watch<PerfumeProvider>();
    final Color primaryColor = Theme.of(context).colorScheme.primary;

    return Scaffold(
      // Barra superior ampliada (76 px) para lucir el logotipo, el switch de tema y favoritos.
      appBar: AppBar(
        toolbarHeight: 76,
        centerTitle: true,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Logotipo circular ampliado a 50x50 px para mayor visibilidad.
            ClipOval(
              child: Image.asset(
                'assets/images/Logo.jpeg',
                height: 50,
                width: 50,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => const Icon(Icons.spa, size: 32),
              ),
            ),
            const SizedBox(width: 12),
            const Text(
              "Brisa d' Essència",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        actions: [
          // Switch del componente de investigación: alterna tema claro/oscuro persistente.
          Icon(provider.isDarkMode ? Icons.dark_mode : Icons.light_mode, size: 20),
          Switch(
            value: provider.isDarkMode,
            onChanged: (bool value) => provider.toggleTheme(value),
          ),
          // Botón para navegar a la pantalla de Favoritos con contador dinámico.
          IconButton(
            tooltip: 'Mis Favoritos',
            icon: Badge(
              label: Text('${provider.favoritesCount}'),
              isLabelVisible: provider.favoritesCount > 0,
              child: const Icon(Icons.favorite),
            ),
            onPressed: () {
              // Navega a la pantalla de favoritos usando Navigator.push.
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const FavoritesScreen()),
              );
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      // Cuerpo principal con eslogan, buscador y catálogo dinámico.
      body: Column(
        children: [
          // Eslogan institucional de la marca.
          Padding(
            padding: const EdgeInsets.only(top: 10, left: 12, right: 12),
            child: Text(
              'Descubre tu próxima esencia • @brisa_de_essencia',
              style: TextStyle(
                fontStyle: FontStyle.italic,
                fontWeight: FontWeight.w600,
                color: primaryColor,
              ),
            ),
          ),
          // Campo de búsqueda rápida en la parte superior.
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              onChanged: provider.updateSearchQuery,
              decoration: InputDecoration(
                hintText: 'Buscar perfume o marca...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),

          // Botón para consultar el historial de reservas almacenadas.
          Padding(
            padding: const EdgeInsets.only(
              left: 12,
              right: 12,
              bottom: 12,
            ),
            child: SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                icon: const Icon(Icons.history),
                label: Text(
                  'Mis Reservas (${provider.reservations.length})',
                ),
                onPressed: () {
                  // Navega a la pantalla del historial de reservas.
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const ReservationsScreen(),
                    ),
                  );
                },
              ),
            ),
          ),

          // Opciones para ordenar el catálogo por precio o calificación.
          SortSelector(
            selected: provider.sortOption,
            onChanged: provider.updateSortOption,
          ),
          const SizedBox(height: 8),
          // Área expandida que muestra carga, error o la cuadrícula de perfumes.
          Expanded(child: _buildBody(context, provider, primaryColor)),
        ],
      ),

      // Barra inferior fija para evitar que el botón oculte los productos.
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
          child: SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton.icon(
              icon: const Icon(Icons.shopping_bag_outlined),
              label: const Text(
                'Reservar',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              onPressed: () {
                // Navega a la pantalla del formulario de reserva.
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const OrderFormScreen(),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  // Método auxiliar que decide qué vista mostrar según el estado (R5: carga, error o datos).
  Widget _buildBody(
    BuildContext context,
    PerfumeProvider provider,
    Color primaryColor,
  ) {
    // 1. Estado de carga: muestra un spinner centrado.
    if (provider.isLoading) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(color: primaryColor),
            const SizedBox(height: 12),
            const Text('Cargando fragancias exclusivas...'),
          ],
        ),
      );
    }

    // 2. Estado de error: muestra mensaje y botón de reintento (R5).
    if (provider.errorMessage != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.wifi_off, size: 56, color: Colors.redAccent),
              const SizedBox(height: 12),
              Text(provider.errorMessage!, textAlign: TextAlign.center),
              const SizedBox(height: 16),
              // Botón para reintentar la petición HTTP.
              ElevatedButton.icon(
                onPressed: provider.loadPerfumes,
                icon: const Icon(Icons.refresh),
                label: const Text('Reintentar'),
              ),
            ],
          ),
        ),
      );
    }

    // Obtiene la lista filtrada de perfumes.
    final perfumes = provider.filteredPerfumes;

    // Si la búsqueda no arrojó coincidencias, informa al usuario.
    if (perfumes.isEmpty) {
      return const Center(
        child: Text('No se encontraron perfumes con ese criterio.'),
      );
    }

    // 3. Estado con datos: GridView.builder adaptable a móvil y escritorio (Requisito R4).
    return GridView.builder(
      // Reduce el espacio inferior porque el botón ya no es flotante.
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
      itemCount: perfumes.length,
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 240, // Ancho máximo por tarjeta (2 cols en celular, 4-5 en PC).
        mainAxisExtent: 320, // Alto fijo proporcional para evitar imágenes gigantes.
        crossAxisSpacing: 14, // Espacio horizontal entre tarjetas.
        mainAxisSpacing: 14, // Espacio vertical entre tarjetas.
      ),
      itemBuilder: (context, index) {
        final perfume = perfumes[index];
        return PerfumeCard(
          perfume: perfume,
          isFavorite: provider.isFavorite(perfume.id),
          onToggleFavorite: () => provider.toggleFavorite(perfume.id),
          onTap: () {
            // Navega a la pantalla de detalle enviando el objeto perfume seleccionado (R1).
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => PerfumeDetailScreen(perfume: perfume),
              ),
            );
          },
        );
      },
    );
  }
}
