// Reglas de validación del formulario de reserva. Cada método devuelve null
// cuando el valor es válido o el mensaje que se muestra bajo el campo.
class ReservationValidators {
  // Máximo de unidades por reserva cuando no se conoce el stock del perfume.
  static const int maxPerOrder = 10;

  // usuario@dominio.ext: sin espacios, un solo @ y una extensión de 2 o más letras.
  static final RegExp _email = RegExp(r'^[^\s@]+@[^\s@]+\.[A-Za-z]{2,}$');

  static String? name(String? value) {
    final String text = value?.trim() ?? '';
    if (text.isEmpty) return 'Por favor ingresa tu nombre.';
    if (text.length < 3) return 'El nombre debe tener al menos 3 caracteres.';
    return null;
  }

  static String? email(String? value) {
    final String text = value?.trim() ?? '';
    if (text.isEmpty) return 'Por favor ingresa tu correo.';
    if (!_email.hasMatch(text)) {
      return 'Ingresa un correo electrónico válido (ej. usuario@dominio.com).';
    }
    return null;
  }

  static String? perfume(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Indica el nombre del perfume que deseas reservar.';
    }
    return null;
  }

  // Unidades que se pueden pedir: 10 o menos si el stock es menor.
  static int maxQuantity(int? stock) {
    if (stock == null || stock > maxPerOrder) return maxPerOrder;
    return stock < 0 ? 0 : stock;
  }

  static String? quantity(String? value, {int? stock}) {
    final int max = maxQuantity(stock);
    if (max == 0) return 'Este perfume no tiene unidades disponibles.';

    final int? qty = int.tryParse(value?.trim() ?? '');
    if (qty == null || qty < 1 || (qty > max && max == maxPerOrder)) {
      return 'Ingresa un número válido entre 1 y $max.';
    }
    if (qty > max) {
      return max == 1
          ? 'Solo hay 1 unidad disponible.'
          : 'Solo hay $max unidades disponibles.';
    }
    return null;
  }
}
