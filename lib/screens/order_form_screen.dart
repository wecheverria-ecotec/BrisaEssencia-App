
// Importa Material Design de Flutter.
import 'package:material_ui/material_ui.dart';
// Importa Provider para acceder al estado de la aplicación.
import 'package:provider/provider.dart';
// Importa la paleta institucional.
import '../theme/app_theme.dart';
// Importa el modelo de reservas.
import '../models/reservation_model.dart';
// Importa el proveedor de perfumes y reservas.
import '../providers/perfume_provider.dart';

// Pantalla de formulario para reservar un perfume en Brisa d' Essència (Requisito R7).
class OrderFormScreen extends StatefulWidget {
  // Nombre opcional del perfume si el usuario llega desde la pantalla de detalle.
  final String? initialPerfumeName;

  const OrderFormScreen({super.key, this.initialPerfumeName});

  @override
  State<OrderFormScreen> createState() => _OrderFormScreenState();
}

class _OrderFormScreenState extends State<OrderFormScreen> {
  // Llave global que permite validar todos los campos del Form al mismo tiempo.
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  // Controladores para leer el texto escrito por el usuario en cada campo.
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _quantityController = TextEditingController(text: '1');
  late final TextEditingController _perfumeController;

  // Evita registrar varias veces la misma reserva mientras se guarda.
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    // Prellena el campo de perfume si se recibió uno desde la pantalla de detalle.
    _perfumeController = TextEditingController(
      text: widget.initialPerfumeName ?? '',
    );
  }

  @override
  void dispose() {
    // Libera la memoria de los controladores cuando se cierra esta pantalla.
    _nameController.dispose();
    _emailController.dispose();
    _quantityController.dispose();
    _perfumeController.dispose();
    super.dispose();
  }

  // Método que ejecuta las validaciones y guarda la reserva.
  Future<void> _submitOrder() async {
    // Evita pulsaciones repetidas mientras se guarda.
    if (_isSaving) return;

    // Ejecuta las validaciones de todos los campos del formulario.
    if (!_formKey.currentState!.validate()) return;

    // Deshabilita temporalmente el botón de confirmación.
    setState(() {
      _isSaving = true;
    });

    // Crea una reserva con los datos ingresados por el usuario.
    final Reservation reservation = Reservation(
      name: _nameController.text.trim(),
      email: _emailController.text.trim(),
      perfumeName: _perfumeController.text.trim(),
      quantity: int.parse(_quantityController.text),
      date: DateTime.now().toIso8601String(),
    );

    try {
      // Guarda la reserva mediante el Provider y SharedPreferences.
      await context.read<PerfumeProvider>().addReservation(reservation);

      // Verifica que la pantalla continúe activa.
      if (!mounted) return;

      // Muestra la confirmación después de guardar correctamente.
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: AppTheme.olivePrimary,
          content: Text(
            'Reserva guardada localmente para ${reservation.name} '
            '(${reservation.quantity} u. de ${reservation.perfumeName}).',
            style: const TextStyle(color: Colors.white),
          ),
        ),
      );

      // Regresa a la pantalla anterior tras confirmar.
      Navigator.pop(context);

    } catch (e) {
      // Informa al usuario si ocurre un error al guardar la reserva.
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          backgroundColor: Colors.red,
          content: Text(
            'No se pudo guardar la reserva. Intenta nuevamente.',
            style: TextStyle(color: Colors.white),
          ),
        ),
      );

    } finally {
      // Habilita nuevamente el botón si la pantalla continúa activa.
      if (mounted) {
        setState(() {
          _isSaving = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Reservar Fragancia')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        // Widget Form que agrupa y valida los campos de entrada.
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                "Tu esencia, tu momento — Completa tus datos para reservar:",
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 16),

              // Campo 1: Nombre completo (Validación 1: obligatorio y mínimo 3 caracteres).
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Nombre completo',
                  prefixIcon: Icon(Icons.person_outline),
                  border: OutlineInputBorder(),
                ),
                validator: (String? value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Por favor ingresa tu nombre.';
                  }
                  if (value.trim().length < 3) {
                    return 'El nombre debe tener al menos 3 caracteres.';
                  }
                  return null; // Retorna null cuando el campo es válido.
                },
              ),
              const SizedBox(height: 14),

              // Campo 2: Correo electrónico (Validación 2: formato válido con @ y punto).
              TextFormField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: 'Correo electrónico',
                  prefixIcon: Icon(Icons.email_outlined),
                  border: OutlineInputBorder(),
                ),
                validator: (String? value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Por favor ingresa tu correo.';
                  }
                  if (!value.contains('@') || !value.contains('.')) {
                    return 'Ingresa un correo electrónico válido (ej. usuario@dominio.com).';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 14),

              // Campo 3: Perfume deseado (Validación 3: no puede quedar vacío).
              TextFormField(
                controller: _perfumeController,
                decoration: const InputDecoration(
                  labelText: 'Nombre del perfume',
                  prefixIcon: Icon(Icons.spa_outlined),
                  border: OutlineInputBorder(),
                ),
                validator: (String? value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Indica el nombre del perfume que deseas reservar.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 14),

              // Campo 4: Cantidad (Validación 4: número entero entre 1 y 10).
              TextFormField(
                controller: _quantityController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Cantidad (1 a 10)',
                  prefixIcon: Icon(Icons.numbers),
                  border: OutlineInputBorder(),
                ),
                validator: (String? value) {
                  final int? qty = int.tryParse(value ?? '');
                  if (qty == null || qty < 1 || qty > 10) {
                    return 'Ingresa un número válido entre 1 y 10.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),

              // Botón para validar y guardar el formulario.
              SizedBox(
                height: 48,
                child: ElevatedButton.icon(
                  onPressed: _isSaving ? null : _submitOrder,
                  icon: const Icon(Icons.check_circle_outline),
                  label: Text(
                    _isSaving ? 'Guardando...' : 'Confirmar Reserva',
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
