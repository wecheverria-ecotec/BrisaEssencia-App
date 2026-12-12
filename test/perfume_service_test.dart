import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:brisa_essencia_store_app/providers/perfume_provider.dart';
import 'package:brisa_essencia_store_app/services/perfume_service.dart';

const Map<String, dynamic> _sample = {
  'products': [
    {
      'id': 6,
      'title': 'Calvin Klein CK One',
      'description': 'Fragancia unisex.',
      'price': 49.99,
      'rating': 4.37,
      'brand': 'Calvin Klein',
      'thumbnail': 'https://cdn.dummyjson.com/ck-one.png',
      'stock': 17,
    },
  ],
};

PerfumeService _serviceReturning(http.Response response) {
  return PerfumeService(client: MockClient((_) async => response));
}

Matcher _throwsMessage(String fragment) {
  return throwsA(
    isA<CatalogException>().having(
      (e) => e.message,
      'message',
      contains(fragment),
    ),
  );
}

void main() {
  group('PerfumeService', () {
    test(
      'consulta el endpoint de fragancias y convierte la respuesta',
      () async {
        Uri? requested;
        final PerfumeService service = PerfumeService(
          client: MockClient((request) async {
            requested = request.url;
            return http.Response(jsonEncode(_sample), 200);
          }),
        );

        final perfumes = await service.fetchPerfumes();

        expect(requested?.path, '/products/category/fragrances');
        expect(perfumes, hasLength(1));
        expect(perfumes.first.title, 'Calvin Klein CK One');
        expect(perfumes.first.stock, 17);
      },
    );

    test('un código distinto de 200 informa el código', () {
      final service = _serviceReturning(http.Response('', 503));
      expect(service.fetchPerfumes(), _throwsMessage('código 503'));
    });

    test('sin conexión muestra un mensaje de red', () {
      final service = PerfumeService(
        client: MockClient((_) async => throw http.ClientException('offline')),
      );
      expect(service.fetchPerfumes(), _throwsMessage('No hay conexión'));
    });

    test('si el servidor no responde a tiempo avisa la demora', () {
      final service = PerfumeService(
        client: MockClient((_) async {
          await Future<void>.delayed(const Duration(milliseconds: 200));
          return http.Response(jsonEncode(_sample), 200);
        }),
        timeout: const Duration(milliseconds: 20),
      );
      expect(service.fetchPerfumes(), _throwsMessage('tardó demasiado'));
    });

    test('un cuerpo que no es JSON se informa como formato inválido', () {
      final service = _serviceReturning(http.Response('<html>', 200));
      expect(service.fetchPerfumes(), _throwsMessage('formato esperado'));
    });

    test('un JSON sin la lista products se informa como formato inválido', () {
      final service = _serviceReturning(http.Response('{"total": 0}', 200));
      expect(service.fetchPerfumes(), _throwsMessage('formato esperado'));
    });
  });

  group('PerfumeProvider.loadPerfumes', () {
    test('guarda el mensaje del servicio y quita la carga', () async {
      final provider = PerfumeProvider(
        service: _serviceReturning(http.Response('', 500)),
      );

      await provider.loadPerfumes();

      expect(provider.isLoading, isFalse);
      expect(provider.errorMessage, contains('código 500'));
      expect(provider.errorMessage, isNot(contains('Exception')));
    });

    test('limpia el error cuando el reintento funciona', () async {
      var calls = 0;
      final provider = PerfumeProvider(
        service: PerfumeService(
          client: MockClient((_) async {
            calls++;
            return calls == 1
                ? http.Response('', 500)
                : http.Response(jsonEncode(_sample), 200);
          }),
        ),
      );

      await provider.loadPerfumes();
      await provider.loadPerfumes();

      expect(provider.errorMessage, isNull);
      expect(provider.filteredPerfumes, hasLength(1));
    });
  });
}
