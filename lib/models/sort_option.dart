import 'perfume_model.dart';

// Criterios disponibles para ordenar el catálogo.
enum SortOption {
  relevance('Relevancia'),
  priceLowToHigh('Menor precio'),
  priceHighToLow('Mayor precio'),
  topRated('Mejor calificados');

  const SortOption(this.label);

  // Texto que se muestra en el selector.
  final String label;
}

// Devuelve una copia ordenada de la lista; relevance conserva el orden de la API.
// Los empates se resuelven por nombre para que el resultado no cambie entre llamadas.
List<Perfume> sortPerfumes(List<Perfume> perfumes, SortOption option) {
  final List<Perfume> sorted = List.of(perfumes);
  if (option == SortOption.relevance) return sorted;

  int byTitle(Perfume a, Perfume b) => a.title.compareTo(b.title);

  sorted.sort((a, b) {
    final int result = switch (option) {
      SortOption.priceLowToHigh => a.price.compareTo(b.price),
      SortOption.priceHighToLow => b.price.compareTo(a.price),
      SortOption.topRated => b.rating.compareTo(a.rating),
      SortOption.relevance => 0,
    };
    return result != 0 ? result : byTitle(a, b);
  });
  return sorted;
}
