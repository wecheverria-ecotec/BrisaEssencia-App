import 'package:flutter_test/flutter_test.dart';
import 'package:brisa_essencia_store_app/utils/validators.dart';

void main() {
  group('name', () {
    test('rechaza vacío y solo espacios', () {
      expect(ReservationValidators.name(null), isNotNull);
      expect(ReservationValidators.name('   '), isNotNull);
    });

    test('cuenta los caracteres sin los espacios de los extremos', () {
      expect(ReservationValidators.name('  ab  '), contains('3 caracteres'));
      expect(ReservationValidators.name(' Ana '), isNull);
    });
  });

  group('email', () {
    test('acepta correos con usuario, dominio y extensión', () {
      expect(ReservationValidators.email('wilmer@ecotec.edu.ec'), isNull);
      expect(ReservationValidators.email(' ana.perez@gmail.com '), isNull);
    });

    test('rechaza formatos que la validación anterior aceptaba', () {
      for (final String value in [
        'a.@',
        '@.',
        'juan.perez@correo',
        'ana @mail.com',
      ]) {
        expect(ReservationValidators.email(value), isNotNull, reason: value);
      }
    });
  });

  test('perfume obligatorio', () {
    expect(ReservationValidators.perfume(''), isNotNull);
    expect(ReservationValidators.perfume('CK One'), isNull);
  });

  group('quantity', () {
    test('sin stock conocido permite de 1 a 10', () {
      expect(ReservationValidators.quantity('1'), isNull);
      expect(ReservationValidators.quantity('10'), isNull);
      expect(ReservationValidators.quantity('0'), contains('entre 1 y 10'));
      expect(ReservationValidators.quantity('11'), contains('entre 1 y 10'));
      expect(ReservationValidators.quantity('dos'), isNotNull);
    });

    test('no deja reservar más que el stock', () {
      expect(ReservationValidators.quantity('3', stock: 3), isNull);
      expect(
        ReservationValidators.quantity('5', stock: 3),
        'Solo hay 3 unidades disponibles.',
      );
      expect(
        ReservationValidators.quantity('2', stock: 1),
        'Solo hay 1 unidad disponible.',
      );
    });

    test('un stock mayor a 10 mantiene el tope de 10', () {
      expect(ReservationValidators.maxQuantity(50), 10);
      expect(ReservationValidators.quantity('11', stock: 50), isNotNull);
    });

    test('sin unidades no permite reservar', () {
      expect(
        ReservationValidators.quantity('1', stock: 0),
        'Este perfume no tiene unidades disponibles.',
      );
    });
  });
}
