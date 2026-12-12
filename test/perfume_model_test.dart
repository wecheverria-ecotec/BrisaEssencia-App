import 'package:flutter_test/flutter_test.dart';
import 'package:brisa_essencia_store_app/models/perfume_model.dart';

void main() {
  group('Perfume', () {
    test('fromJson lee todos los campos y convierte los números', () {
      final perfume = Perfume.fromJson({
        'id': 7,
        'title': 'Chanel Coco Noir',
        'description': 'Notas de pomelo y bergamota.',
        'price': 129,
        'rating': 4.26,
        'brand': 'Chanel',
        'thumbnail': 'https://cdn.dummyjson.com/coco-noir.png',
        'stock': 41.0,
      });

      expect(perfume.id, 7);
      expect(perfume.title, 'Chanel Coco Noir');
      expect(perfume.price, 129.0);
      expect(perfume.rating, 4.26);
      expect(perfume.brand, 'Chanel');
      expect(perfume.stock, 41);
    });

    test('fromJson usa valores por defecto cuando faltan campos', () {
      final perfume = Perfume.fromJson({'id': 3});

      expect(perfume.title, 'Fragancia sin nombre');
      expect(perfume.description, 'Sin descripción disponible.');
      expect(perfume.price, 0.0);
      expect(perfume.brand, "Brisa d' Essència");
      expect(perfume.thumbnail, '');
      expect(perfume.stock, 0);
    });

    test('toJson y fromJson conservan los datos', () {
      const original = Perfume(
        id: 1,
        title: 'Gucci Bloom',
        description: 'Floral.',
        price: 79.99,
        rating: 2.69,
        brand: 'Gucci',
        thumbnail: 'https://cdn.dummyjson.com/bloom.png',
        stock: 9,
      );

      final copy = Perfume.fromJson(original.toJson());

      expect(copy.toJson(), original.toJson());
    });
  });
}
