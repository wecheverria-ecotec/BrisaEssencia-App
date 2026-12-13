// Importa Material Design de Flutter.
import 'package:material_ui/material_ui.dart';

// Importa la pantalla del historial de reservas.
import '../screens/reservations_screen.dart';

// Botón del catálogo que muestra cuántas reservas hay y abre el historial.
class ReservationsButton extends StatelessWidget {
  // Cantidad de reservas guardadas que aparece en el texto del botón.
  final int count;

  const ReservationsButton({super.key, required this.count});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 12, right: 12, bottom: 12),
      child: SizedBox(
        width: double.infinity,
        child: OutlinedButton.icon(
          icon: const Icon(Icons.history),
          label: Text('Mis Reservas ($count)'),
          onPressed: () {
            // Navega a la pantalla del historial de reservas.
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ReservationsScreen()),
            );
          },
        ),
      ),
    );
  }
}
