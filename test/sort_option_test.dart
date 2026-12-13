import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:brisa_essencia_store_app/models/perfume_model.dart';
import 'package:brisa_essencia_store_app/models/sort_option.dart';
import 'package:brisa_essencia_store_app/widgets/sort_selector.dart';

Perfume _perfume(int id, String title, double price, double rating) {
  return Perfume(
    id: id,
    title: title,
    description: '',
    price: price,
    rating: rating,
    brand: 'Marca',
    thumbnail: '',
    stock: 1,
  );
}

List<String> _titles(List<Perfume> perfumes) =>
    perfumes.map((p) => p.title).toList();

void main() {
  final List<Perfume> catalog = [
    _perfume(1, 'Gucci Bloom', 79.99, 2.69),
    _perfume(2, 'Chanel Coco Noir', 129.99, 4.26),
    _perfume(3, 'Calvin Klein CK One', 49.99, 4.37),
    _perfume(4, 'Dolce Shine', 69.99, 4.37),
  ];

  group('sortPerfumes', () {
    test('relevancia conserva el orden de la API', () {
      expect(_titles(sortPerfumes(catalog, SortOption.relevance)), [
        'Gucci Bloom',
        'Chanel Coco Noir',
        'Calvin Klein CK One',
        'Dolce Shine',
      ]);
    });

    test('menor precio primero', () {
      expect(_titles(sortPerfumes(catalog, SortOption.priceLowToHigh)), [
        'Calvin Klein CK One',
        'Dolce Shine',
        'Gucci Bloom',
        'Chanel Coco Noir',
      ]);
    });

    test('mayor precio primero', () {
      expect(_titles(sortPerfumes(catalog, SortOption.priceHighToLow)), [
        'Chanel Coco Noir',
        'Gucci Bloom',
        'Dolce Shine',
        'Calvin Klein CK One',
      ]);
    });

    test('mejor calificados primero y empates por nombre', () {
      expect(_titles(sortPerfumes(catalog, SortOption.topRated)), [
        'Calvin Klein CK One',
        'Dolce Shine',
        'Chanel Coco Noir',
        'Gucci Bloom',
      ]);
    });

    test('no modifica la lista original', () {
      sortPerfumes(catalog, SortOption.priceHighToLow);
      expect(catalog.first.title, 'Gucci Bloom');
    });
  });

  testWidgets('SortSelector marca la opción activa y avisa el cambio', (
    WidgetTester tester,
  ) async {
    SortOption? chosen;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SortSelector(
            selected: SortOption.relevance,
            onChanged: (option) => chosen = option,
          ),
        ),
      ),
    );

    final ChoiceChip active = tester.widget(
      find.widgetWithText(ChoiceChip, 'Relevancia'),
    );
    expect(active.selected, isTrue);

    await tester.tap(find.text('Menor precio'));
    expect(chosen, SortOption.priceLowToHigh);
  });
}
