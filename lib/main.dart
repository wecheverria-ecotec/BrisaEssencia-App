// Importa Material Design de Flutter.
import 'package:material_ui/material_ui.dart';
// Importa Provider para inyectar el estado global en toda la aplicación.
import 'package:provider/provider.dart';
// Importa el provider de perfumes y preferencias.
import 'providers/perfume_provider.dart';
// Importa la pantalla principal.
import 'screens/home_screen.dart';
// Importa los temas claro y oscuro de Brisa d' Essència.
import 'theme/app_theme.dart';

// Función principal que inicia la ejecución de la aplicación Flutter.
void main() {
  // Asegura que los enlaces internos de Flutter estén listos antes de usar SharedPreferences.
  WidgetsFlutterBinding.ensureInitialized();
  // Ejecuta el widget raíz envuelto en ChangeNotifierProvider.
  runApp(
    ChangeNotifierProvider(
      // Crea el PerfumeProvider y ejecuta initApp() automáticamente al arrancar.
      create: (_) => PerfumeProvider()..initApp(),
      child: const BrisaEssenciaApp(),
    ),
  );
}

// Widget raíz de la aplicación Brisa d' Essència.
class BrisaEssenciaApp extends StatelessWidget {
  const BrisaEssenciaApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Lee el valor de isDarkMode para cambiar el tema de toda la app en tiempo real.
    final bool isDarkMode = context.watch<PerfumeProvider>().isDarkMode;

    return MaterialApp(
      // Oculta la cinta roja de "DEBUG" en la esquina superior derecha.
      debugShowCheckedModeBanner: false,
      // Título de la aplicación visible en la pestaña web o selector de apps.
      title: "Brisa d' Essència",
      // Tema cuando el modo claro está activo.
      theme: AppTheme.lightTheme,
      // Tema cuando el modo oscuro está activo.
      darkTheme: AppTheme.darkTheme,
      // Decide dinámicamente qué tema aplicar según la preferencia guardada.
      themeMode: isDarkMode ? ThemeMode.dark : ThemeMode.light,
      // Pantalla inicial de la aplicación.
      home: const HomeScreen(),
    );
  }
}