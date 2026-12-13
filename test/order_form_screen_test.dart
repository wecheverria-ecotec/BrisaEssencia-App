import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:brisa_essencia_store_app/providers/perfume_provider.dart';
import 'package:brisa_essencia_store_app/screens/order_form_screen.dart';

// Abre el formulario desde una pantalla previa, como en la app. Devuelve el
// provider para revisar las reservas guardadas.
Future<PerfumeProvider> _openForm(
  WidgetTester tester,
  OrderFormScreen form,
) async {
  SharedPreferences.setMockInitialValues({});
  final provider = PerfumeProvider();
  await tester.pumpWidget(
    ChangeNotifierProvider.value(
      value: provider,
      child: MaterialApp(
        home: Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => form),
              ),
              child: const Text('abrir'),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.tap(find.text('abrir'));
  await tester.pumpAndSettle();
  return provider;
}

Finder _field(String label) => find.widgetWithText(TextFormField, label);

Future<void> _submit(WidgetTester tester) async {
  await tester.ensureVisible(find.text('Confirmar Reserva'));
  await tester.pumpAndSettle();
  await tester.tap(find.text('Confirmar Reserva'));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('muestra los errores de los campos vacíos', (tester) async {
    await _openForm(tester, const OrderFormScreen());
    await tester.enterText(_field('Cantidad (1 a 10)'), '');
    await _submit(tester);

    expect(find.text('Por favor ingresa tu nombre.'), findsOneWidget);
    expect(find.text('Por favor ingresa tu correo.'), findsOneWidget);
    expect(
      find.text('Indica el nombre del perfume que deseas reservar.'),
      findsOneWidget,
    );
    expect(find.text('Ingresa un número válido entre 1 y 10.'), findsOneWidget);
  });

  testWidgets('desde el detalle limita la cantidad al stock', (tester) async {
    await _openForm(
      tester,
      const OrderFormScreen(initialPerfumeName: 'CK One', availableStock: 3),
    );

    final TextField perfume = tester.widget(
      find.descendant(
        of: _field('Nombre del perfume'),
        matching: find.byType(TextField),
      ),
    );
    expect(perfume.readOnly, isTrue);

    await tester.enterText(_field('Nombre completo'), 'Wilmer');
    await tester.enterText(
      _field('Correo electrónico'),
      'wilmer@ecotec.edu.ec',
    );
    await tester.enterText(_field('Cantidad (1 a 3)'), '5');
    await _submit(tester);

    expect(find.text('Solo hay 3 unidades disponibles.'), findsOneWidget);
    expect(find.byType(OrderFormScreen), findsOneWidget);
  });

  testWidgets('la cantidad solo acepta dígitos', (tester) async {
    await _openForm(tester, const OrderFormScreen());
    await tester.enterText(_field('Cantidad (1 a 10)'), '2a-');

    final TextFormField quantity = tester.widget(_field('Cantidad (1 a 10)'));
    expect(quantity.controller!.text, '2');
  });

  testWidgets('una reserva válida se guarda sin espacios sobrantes y vuelve', (
    tester,
  ) async {
    final provider = await _openForm(tester, const OrderFormScreen());
    await tester.enterText(_field('Nombre completo'), '  Ana Pérez  ');
    await tester.enterText(_field('Correo electrónico'), 'ana@gmail.com');
    await tester.enterText(_field('Nombre del perfume'), 'Gucci Bloom');
    await tester.enterText(_field('Cantidad (1 a 10)'), '2');
    await _submit(tester);

    expect(find.byType(OrderFormScreen), findsNothing);
    expect(
      find.text(
        'Reserva guardada localmente para Ana Pérez (2 u. de Gucci Bloom).',
      ),
      findsOneWidget,
    );
    expect(provider.reservations.single.name, 'Ana Pérez');
    expect(provider.reservations.single.quantity, 2);
  });
}
