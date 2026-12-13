
// Importa Material Design de Flutter.
import 'package:material_ui/material_ui.dart';
// Importa Provider para consultar las reservas almacenadas.
import 'package:provider/provider.dart';
// Importa el proveedor de perfumes y reservas.
import '../providers/perfume_provider.dart';

// Pantalla que muestra el historial de reservas del usuario.
class ReservationsScreen extends StatelessWidget {
  const ReservationsScreen({super.key});

  // Método para presentar la fecha y hora de la reserva.
  String _formatDate(String value) {
    final DateTime? date = DateTime.tryParse(value);

    if (date == null) return value;

    final String day = date.day.toString().padLeft(2, '0');
    final String month = date.month.toString().padLeft(2, '0');
    final String hour = date.hour.toString().padLeft(2, '0');
    final String minute = date.minute.toString().padLeft(2, '0');

    return '$day/$month/${date.year} - $hour:$minute';
  }

  @override
  Widget build(BuildContext context) {
    // Obtiene las reservas almacenadas en el Provider.
    final provider = context.watch<PerfumeProvider>();
    final reservations = provider.reservations;

    final Color primaryColor =
        Theme.of(context).colorScheme.primary;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mis Reservas'),
      ),

      // Comprueba si existen reservas registradas.
      body: reservations.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.shopping_bag_outlined,
                    size: 64,
                    color: primaryColor,
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'No tienes reservas registradas.',
                    style: TextStyle(fontSize: 16),
                  ),
                ],
              ),
            )

          // Muestra la lista de reservas almacenadas.
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: reservations.length,
              itemBuilder: (context, index) {
                final reservation = reservations[index];

                // Tarjeta con la información de cada reserva.
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Nombre del perfume reservado.
                        Row(
                          children: [
                            Icon(
                              Icons.spa_outlined,
                              color: primaryColor,
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                reservation.perfumeName,
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),

                        const Divider(),

                        // Datos registrados en el formulario.
                        Text('Nombre: ${reservation.name}'),
                        const SizedBox(height: 6),

                        Text('Correo: ${reservation.email}'),
                        const SizedBox(height: 6),

                        Text('Cantidad: ${reservation.quantity}'),
                        const SizedBox(height: 6),

                        Text(
                          'Fecha: ${_formatDate(reservation.date)}',
                        ),

                        const SizedBox(height: 10),

                        Text(
                          'Guardada localmente',
                          style: TextStyle(
                            color: primaryColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
