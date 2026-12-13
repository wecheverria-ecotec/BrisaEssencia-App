
 // Clase que representa una reserva de perfume.
class Reservation {
  final String name;
  final String email;
  final String perfumeName;
  final int quantity;
  final String date;

  // Constructor de la reserva.
  const Reservation({
    required this.name,
    required this.email,
    required this.perfumeName,
    required this.quantity,
    required this.date,
  });

  // Convierte los datos almacenados en un objeto Reservation.
  factory Reservation.fromJson(Map<String, dynamic> json) {
    return Reservation(
      name: json['name'] as String,
      email: json['email'] as String,
      perfumeName: json['perfumeName'] as String,
      quantity: json['quantity'] as int,
      date: json['date'] as String,
    );
  }

  // Convierte la reserva en un mapa para guardar sus datos.
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'perfumeName': perfumeName,
      'quantity': quantity,
      'date': date,
    };
  }
}
