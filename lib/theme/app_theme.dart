// Importa los componentes visuales de Material Design de Flutter.
import 'package:material_ui/material_ui.dart';

// Clase que centraliza la paleta de colores y los temas claro/oscuro de Brisa d' Essència.
class AppTheme {
  // Color primario institucional: Verde Oliva oscuro extraído del logotipo.
  static const Color olivePrimary = Color(0xFF2E3D23);
  // Color secundario: Verde Salvia suave para destacar elementos en modo oscuro.
  static const Color sageAccent = Color(0xFF8FA67E);
  // Fondo principal en modo claro: Blanco crema cálido.
  static const Color creamLight = Color(0xFFFAF9F6);
  // Fondo principal en modo oscuro: Verde bosque profundo.
  static const Color forestDark = Color(0xFF12170F);

  // Definición del Tema Claro (Light Mode).
  static final ThemeData lightTheme = ThemeData(
    // Habilita los estilos modernos de Material 3.
    useMaterial3: true,
    // Indica que el brillo general del tema es claro.
    brightness: Brightness.light,
    // Genera el esquema de colores a partir del verde oliva institucional.
    colorScheme: ColorScheme.fromSeed(
      seedColor: olivePrimary,
      primary: olivePrimary,
      secondary: sageAccent,
      brightness: Brightness.light,
    ),
    // Color de fondo general de todas las pantallas en modo claro.
    scaffoldBackgroundColor: creamLight,
    // Estilo global para la barra superior (AppBar).
    appBarTheme: const AppBarTheme(
      backgroundColor: olivePrimary,
      foregroundColor: creamLight,
      centerTitle: true,
      elevation: 2,
    ),
    // Estilo global para los botones elevados principales.
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: olivePrimary,
        foregroundColor: creamLight,
        textStyle: const TextStyle(fontWeight: FontWeight.bold),
      ),
    ),
  );

  // Definición del Tema Oscuro (Dark Mode).
  static final ThemeData darkTheme = ThemeData(
    // Habilita los estilos modernos de Material 3.
    useMaterial3: true,
    // Indica que el brillo general del tema es oscuro.
    brightness: Brightness.dark,
    // Genera el esquema de colores adaptado a fondos oscuros.
    colorScheme: ColorScheme.fromSeed(
      seedColor: olivePrimary,
      primary: sageAccent,
      secondary: creamLight,
      brightness: Brightness.dark,
    ),
    // Color de fondo general de todas las pantallas en modo oscuro.
    scaffoldBackgroundColor: forestDark,
    // Estilo global para el AppBar en modo oscuro.
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF1C2417),
      foregroundColor: creamLight,
      centerTitle: true,
      elevation: 2,
    ),
    // Estilo global para los botones elevados en modo oscuro.
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: sageAccent,
        foregroundColor: forestDark,
        textStyle: const TextStyle(fontWeight: FontWeight.bold),
      ),
    ),
  );
}