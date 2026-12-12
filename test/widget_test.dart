import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:brisa_essencia_store_app/main.dart';
import 'package:brisa_essencia_store_app/providers/perfume_provider.dart';

void main() {
  testWidgets('Carga inicial de Brisa d Essencia', (WidgetTester tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => PerfumeProvider(),
        child: const BrisaEssenciaApp(),
      ),
    );
    expect(find.text("Brisa d' Essència"), findsOneWidget);
  });
}