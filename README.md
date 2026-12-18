# Brisa d' Essència

**Aplicación móvil multiplataforma en Flutter para catálogo interactivo de perfumería, gestión de estado reactiva y reservas locales.**

Aplicación desarrollada en Dart y Flutter (`brisa_essencia_store_app`, `v1.0.0+1`) que permite explorar fragancias de autor consumidas desde una API REST externa (**DummyJSON Products / Fragrances**), buscar y ordenar resultados en tiempo real, consultar fichas técnicas con notas olfativas y disponibilidad, gestionar favoritos con persistencia local y registrar reservas personalizadas con validación.

---

## Datos del autor

| Campo | Detalle |
| :--- | :--- |
| **Estudiante** | Wilmer Jesús Echeverría Echeverría |
| **Usuario de GitHub** | `@wecheverria-ecotec` |
| **Institución** | Universidad Ecotec |
| **Carrera** | Ingeniería en Sistemas Inteligentes |
| **Asignatura** | Desarrollo de Aplicaciones Móviles |
| **Docente** | Mgt. Gregorio Manuel Cruz Gonzabay |
| **Identificador Android** | `com.example.brisa_essencia_store_app` |
| **Versión de la app** | `1.0.0+1` |
| **Fecha de entrega original** | 13 de diciembre de 2026 |
| **Última actualización de documentación** | 18 de diciembre de 2026 |

---

## Enlaces oficiales del proyecto

| Recurso | Enlace |
| :--- | :--- |
| **Repositorio principal (GitHub)** | [wecheverria-ecotec/BrisaEssencia-App](https://github.com/wecheverria-ecotec/BrisaEssencia-App) |
| **Instalador Android Release (APK — 49,2 MB)** | [Descargar app-release.apk (Google Drive)](https://drive.google.com/file/d/1j5013CalVzr0ONZzmmQCOM52MIdMghRf/view?usp=drive_link) |
| **Video demostrativo funcional** | [Ver video de demostración (Google Drive)](https://drive.google.com/file/d/1hQqkjK6sSFgsGVtPkPHBUL3z5ucLzWQ-/view?usp=drive_link) |
| **API REST consumida (DummyJSON)** | [https://dummyjson.com/products/category/fragrances](https://dummyjson.com/products/category/fragrances) |
| **PR #8 (fusionado)** | [BrisaEssencia-App/pull/8](https://github.com/wecheverria-ecotec/BrisaEssencia-App/pull/8) |
| **PR #7 (fusionado)** | [BrisaEssencia-App/pull/7](https://github.com/wecheverria-ecotec/BrisaEssencia-App/pull/7) |
| **PR #6 (fusionado)** | [BrisaEssencia-App/pull/6](https://github.com/wecheverria-ecotec/BrisaEssencia-App/pull/6) |
| **PR #5 (fusionado — conflicto resuelto)** | [BrisaEssencia-App/pull/5](https://github.com/wecheverria-ecotec/BrisaEssencia-App/pull/5) |
| **Aporte cruzado a `@javierfcueva`** | [leakradar/pull/2](https://github.com/javierfcueva/leakradar/pull/2) |
| **Aporte cruzado a `@mmalesecotec`** | [ProgramacionIV-Integrador1/pull/3](https://github.com/mmalesecotec/ProgramacionIV-Integrador1/pull/3) |
| **Aporte cruzado a `@Estalin34`** | [IntegrativeActivityd1/pull/5](https://github.com/Estalin34/IntegrativeActivityd1/pull/5) |
| **Informe técnico de evidencias (PDF)** | `Act_Integradora_WEcheverria_AppMovil_vf_.pdf` |

---

## Capturas de la aplicación

### Pantallas principales

| Catálogo (tema claro) | Detalle de fragancia | Favoritos persistentes | Formulario de reserva |
| :---: | :---: | :---: | :---: |
| ![Catálogo claro](screenshots/01_catalogo_claro.png) | ![Detalle de fragancia](screenshots/04_detalle_perfume.png) | ![Favoritos](screenshots/05_favoritos.png) | ![Formulario de reserva](screenshots/06_formulario_reserva.png) |

### Estados, tema oscuro y filtros

| Estado de carga | Catálogo (modo oscuro) | Búsqueda y filtros |
| :---: | :---: | :---: |
| ![Estado de carga](screenshots/00_cargando_catalogo_claro.png) | ![Catálogo oscuro](screenshots/02_catalogo_oscuro.png) | ![Búsqueda y filtros](screenshots/03_busqueda_filtros.png) |

> La carpeta [`screenshots/`](screenshots/) contiene además las evidencias de ejecución, análisis estático (`evidencia_flutter_analyze.png`, `evidencia_no_issues.png`), manejo de errores y colaboración en GitHub.

---

## Funcionalidades implementadas (R1–R8)

- **Pantallas y navegación tipada (R1):** Cuatro pantallas completas (`HomeScreen`, `PerfumeDetailScreen`, `FavoritesScreen` y `OrderFormScreen`) conectadas con `Navigator.push`, `MaterialPageRoute` y paso de objetos tipados `Perfume`.
- **Consumo asíncrono de API REST (R2):** Peticiones HTTP GET mediante `PerfumeService.fetchPerfumes()` (`async/await`, `Future`) hacia `https://dummyjson.com/products/category/fragrances`, validación de código `200 OK`, `timeout` de **20 segundos** por defecto e inyección opcional de `http.Client` y `timeout` para pruebas.
- **Modelos de datos con *null safety* (R3):** Modelos independientes `Perfume` (`perfume_model.dart`) y `Reservation` (`reservation_model.dart`) con `fromJson`/`toJson`, además del enumerado tipado `SortOption` (`sort_option.dart`).
- **Listas dinámicas, búsqueda y ordenamiento (R4):** Cuadrícula responsiva (`GridView.builder`) con tarjetas `PerfumeCard`, búsqueda en tiempo real por nombre o marca, función `sortPerfumes()` con **4 criterios** (*Relevancia*, *Menor precio*, *Mayor precio* y *Mejor calificados* con desempate alfabético por `title`) y `ListView.builder` en favoritos e historial de reservas.
- **Estados de carga y manejo de errores (R5):** Indicador `CircularProgressIndicator` (`"Cargando fragancias exclusivas..."`), excepción personalizada `CatalogException` con mensajes claros para el usuario ante `TimeoutException`, `http.ClientException`, códigos HTTP distintos de `200`, `FormatException` y `TypeError`, junto con botón funcional **Reintentar**.
- **Persistencia local y tema adaptable (R6):** Almacenamiento clave-valor asíncrono mediante `shared_preferences` y `dart:convert` para favoritos, historial de reservas (clave `brisa_reservations_v1`, insignia `"Guardada localmente"`) y preferencia de tema claro/oscuro.
- **Formulario de reserva con validación (R7):** Formulario controlado con `Form` y `TextFormField` en `OrderFormScreen` respaldado por reglas centralizadas en `lib/utils/validators.dart` (nombre completo, formato de correo electrónico, fragancia y cantidad de `1` a `10`).
- **Arquitectura modular y calidad estática (R8):** Código organizado en **7 carpetas** bajo `lib/`, sin advertencias en `flutter analyze` (`No issues found!`), logotipo oficial (`assets/images/Logo.jpeg`), permiso de red en Android y soporte multiplataforma.

---

## Estructura del proyecto

```text
BrisaEssencia-App/
├── android/                  # Configuración Android (nombre visible, permiso INTERNET)
├── ios/                      # Configuración iOS
├── web/                      # Configuración web
├── windows/                  # Soporte de escritorio Windows
├── linux/                    # Soporte de escritorio Linux
├── macos/                    # Soporte de escritorio macOS
├── assets/
│   └── images/
│       └── Logo.jpeg         # Logotipo oficial e ícono fuente de la aplicación
├── screenshots/              # Capturas de la app y evidencias técnicas
├── lib/
│   ├── main.dart                         # Raíz BrisaEssenciaApp y ChangeNotifierProvider
│   ├── models/
│   │   ├── perfume_model.dart            # Modelo Perfume (fromJson / toJson)
│   │   ├── reservation_model.dart        # Modelo Reservation (historial local)
│   │   └── sort_option.dart              # enum SortOption y función sortPerfumes()
│   ├── providers/
│   │   └── perfume_provider.dart         # Estado reactivo global (ChangeNotifier)
│   ├── services/
│   │   └── perfume_service.dart          # Cliente HTTP GET (timeout 20 s) y CatalogException
│   ├── screens/
│   │   ├── home_screen.dart              # Catálogo, buscador, Mis Reservas y SortSelector
│   │   ├── perfume_detail_screen.dart    # Ficha técnica, stock, calificación y notas
│   │   ├── favorites_screen.dart         # Lista sincronizada de favoritos
│   │   └── order_form_screen.dart        # Formulario validado y reservas guardadas
│   ├── theme/
│   │   └── app_theme.dart                # Paletas claro/oscuro y tipografía
│   ├── utils/
│   │   └── validators.dart               # Reglas de validación del formulario de reserva
│   └── widgets/
│       ├── perfume_card.dart             # Tarjeta reutilizable de fragancia
│       ├── reservations_button.dart      # Botón reutilizable "Mis Reservas"
│       └── sort_selector.dart            # Selector visual de criterios de orden
├── test/
│   └── widget_test.dart                  # Pruebas automatizadas de widgets
├── analysis_options.yaml                 # Reglas del analizador estático
├── pubspec.yaml                          # Dependencias, assets y flutter_launcher_icons
└── README.md
```

---

## Tecnologías y paquetes utilizados

### Entorno de desarrollo

- **Flutter SDK:** `3.50.1` (`channel stable`, revisión `ae9b586f34`)
- **Dart SDK:** `3.14.0` (restricción en `pubspec.yaml`: `^3.14.0`)
- **DevTools:** `2.61.0`

### Dependencias (`dependencies`)

- **`material_ui: ^1.1.0`:** Componentes de interfaz bajo Material Design (adopción del paquete independiente tras la deprecación de `package:flutter/material.dart` a partir de `v3.47.0-0.0.pre`).
- **`cupertino_icons: ^1.0.8`:** Iconografía de estilo Cupertino para soporte multiplataforma.
- **`http: ^1.7.0`:** Peticiones HTTP REST y manejo de respuestas JSON.
- **`provider: ^6.1.6`:** Gestión de estado reactivo basada en `ChangeNotifier`.
- **`shared_preferences: ^2.5.6`:** Persistencia local clave-valor de favoritos, reservas y preferencia de tema.

### Dependencias de desarrollo (`dev_dependencies`)

- **`flutter_lints: ^6.0.0`:** Conjunto oficial de reglas recomendadas para análisis estático.
- **`flutter_launcher_icons: ^0.14.3`:** Generación automatizada de íconos desde `assets/images/Logo.jpeg` para **Android, iOS, web y Windows** (color de fondo y tema web `#2E401C`).
- **`flutter_test` (SDK):** Pruebas de widgets y verificación de interfaz.

---

## Instrucciones para clonar y ejecutar el proyecto

### Requisitos previos

- **Flutter SDK** `3.50.1` (o compatible con Dart `^3.14.0`) instalado y agregado al `PATH` (verificar con `flutter doctor`).
- **Git** instalado.
- Dispositivo físico Android con depuración USB habilitada, emulador Android o navegador compatible.

### Pasos

1. **Clonar el repositorio:**
   ```bash
   git clone [https://github.com/wecheverria-ecotec/BrisaEssencia-App.git](https://github.com/wecheverria-ecotec/BrisaEssencia-App.git)
   cd BrisaEssencia-App
   ```

2. **Instalar dependencias:**
   ```bash
   flutter pub get
   ```

3. **Verificar calidad de código y pruebas:**
   ```bash
   flutter analyze
   flutter test
   ```

4. **Ejecutar la aplicación en modo desarrollo:**
   ```bash
   flutter run
   ```

5. **Compilar el APK de distribución (release):**
   ```bash
   flutter build apk --release
   ```
   - Artefacto generado: `build/app/outputs/flutter-apk/app-release.apk` (**49,2 MB**, con suma de verificación `app-release.apk.sha1`).
   - *Nota para Windows con antivirus activo (p. ej. Kaspersky):* Si Gradle se bloquea en `:app:mergeReleaseNativeLibs`, añade exclusiones temporales para el SDK de Flutter, la caché `.gradle` y la carpeta del proyecto, y reactiva la protección al finalizar.
   - **Validación en dispositivo físico:** Instalado y probado en Android (13/12/2026), superando la verificación de **Google Play Protect** (*"Esta aplicación parece segura"*).

---

## Investigación aplicada

- **Problema arquitectónico resuelto:** Con cuatro pantallas sincronizadas (catálogo, detalle, favoritos y reservas), gestionar el estado mediante `StatefulWidget` y `setState()` genera acoplamiento y reconstrucciones innecesarias. Se aplicó el patrón *Observer* con **`ChangeNotifierProvider` (`provider`)** combinado con serialización JSON en **`shared_preferences`** (`dart:convert`).
- **Alternativas descartadas:** Se mantuvieron `Provider` y `shared_preferences` por su ligereza y coherencia con el alcance de la aplicación, descartando migrar a `Riverpod` o `Hive`.
- **Dificultades técnicas superadas:**
  - *Hidratación inicial asíncrona:* Carga de favoritos, reservas y tema desde el constructor de `PerfumeProvider` seguida de `notifyListeners()`.
  - *Persistencia del orden al limpiar búsqueda:* Desacoplamiento de `_searchQuery` y `_sortOption` dentro del filtrado reactivo del catálogo.
  - *Latencia y resiliencia de red:* Ampliación del `timeout` HTTP de `10 s` a **`20 s`** e implementación de `CatalogException` con mensajes específicos por tipo de fallo (`TimeoutException`, `http.ClientException`, código HTTP, `FormatException` y `TypeError`) y botón **Reintentar**.
  - *Migración por deprecación en Flutter:* Reemplazo de `package:flutter/material.dart` por `package:material_ui/material_ui.dart`, eliminando advertencias `deprecated_member_use` hasta lograr `No issues found!` en `flutter analyze`.

### Fuentes consultadas

- Android Developers. (2026). *App Manifest Overview: `<uses-permission>` and network security configuration*. Google. https://developer.android.com/guide/topics/manifest/manifest-intro
- Flutter Team. (2026). *Simple app state management with Provider*. Google. https://docs.flutter.dev/data-and-backend/state-mgmt/simple
- Flutter Team. (2026). *Persist key-value data on disk with shared_preferences*. Google. https://docs.flutter.dev/cookbook/persistence/key-value
- pub.dev. (2026). *provider package*. Dart & Flutter Package Repository. https://pub.dev/packages/provider
- pub.dev. (2026). *shared_preferences package*. Dart & Flutter Package Repository. https://pub.dev/packages/shared_preferences

---

## Colaboración y flujo Git

El desarrollo siguió un flujo profesional basado en ramas dedicadas, *Conventional Commits*, *Issues*, *Pull Requests* vinculados con `Closes #n`, revisión de código (*Code Review*) y resolución de conflictos sin *push* directo a `main` (**5 ramas** y **5 Pull Requests fusionados** en `main`).

### Equipo y repositorios

| Integrante | Usuario GitHub | Rol | Repositorio |
| :--- | :--- | :--- | :--- |
| Wilmer Jesús Echeverría Echeverría | `@wecheverria-ecotec` | Autor principal de `Brisa d' Essència` y colaborador cruzado | [BrisaEssencia-App](https://github.com/wecheverria-ecotec/BrisaEssencia-App) |
| Javier Cueva | `@javierfcueva` | Colaborador y receptor de mejora de calidad | [leakradar](https://github.com/javierfcueva/leakradar) |
| Marco Males | `@mmalesecotec` | Colaborador y receptor de mejora funcional/UI | [ProgramacionIV-Integrador1](https://github.com/mmalesecotec/ProgramacionIV-Integrador1) |
| Estalin León | `@Estalin34` | Colaborador invitado y receptor de mejora UX | [IntegrativeActivityd1](https://github.com/Estalin34/IntegrativeActivityd1) |

### Pull Requests fusionados en `BrisaEssencia-App`

| PR | Título | Autor | Estado y detalle |
| :--- | :--- | :--- | :--- |
| [PR #8](https://github.com/wecheverria-ecotec/BrisaEssencia-App/pull/8) | `Aportes funcionales y visuales a BrisaEssencia-App` | `@mmalesecotec` | **Fusionado · Aprobado** — Optimización visual de componentes en el catálogo y mejoras de navegación. |
| [PR #7](https://github.com/wecheverria-ecotec/BrisaEssencia-App/pull/7) | `fix: validaciones del formulario de reserva` | `@javierfcueva` | **Fusionado · Aprobado** — Ajustes y reglas de validación en el flujo de reservas (commit de fusión `04e2d59`). |
| [PR #6](https://github.com/wecheverria-ecotec/BrisaEssencia-App/pull/6) | `fix: mensajes de error claros y pruebas del servicio de perfumes` | `@javierfcueva` | **Fusionado · Aprobado** — Mensajes de error diferenciados por tipo de fallo en `PerfumeService` y pruebas de servicio. |
| [PR #5](https://github.com/wecheverria-ecotec/BrisaEssencia-App/pull/5) | `feat: ordenar el catálogo por precio o calificación` | `@javierfcueva` | **Fusionado · Aprobado** — `enum SortOption`, `sortPerfumes()` y `SortSelector`. Conflicto resuelto con `reservation_model.dart` en `perfume_provider.dart` y `home_screen.dart` (commits `c533242` y `fd15a9e`). |
| [PR #1](https://github.com/wecheverria-ecotec/BrisaEssencia-App/pull/1) | `docs(evidencias): agregar capturas de pantalla de la aplicacion` | `@wecheverria-ecotec` | **Fusionado** — Incorporación de capturas de pantalla y evidencias en `screenshots/`. |

### Aportes cruzados enviados por `@wecheverria-ecotec`

| Repositorio destino | Rama / Issue / PR | Descripción técnica |
| :--- | :--- | :--- |
| [javierfcueva/leakradar](https://github.com/javierfcueva/leakradar) | `feature/wecheverria-accesibilidad-ui` · Issue #1 → [PR #2](https://github.com/javierfcueva/leakradar/pull/2) (`Closes #1`, commits `cbc45da`, `ea195cb`, `eb5a370`, +115 líneas) | Extracción de `SecurityTipBanner` con `Semantics`, integración en `HomeScreen` y pruebas en `test/widgets/security_tip_banner_test.dart`. |
| [mmalesecotec/ProgramacionIV-Integrador1](https://github.com/mmalesecotec/ProgramacionIV-Integrador1) | `feature/wecheverria-accesibilidad-carrito` · Issue #2 → [PR #3](https://github.com/mmalesecotec/ProgramacionIV-Integrador1/pull/3) (commits `d34f6cb`, `179ed21`, `fb60ad4`, +156/-47 líneas) | Extracción de `FiltroCategorias` con `Semantics`, `Badge` dinámico del carrito, indicador de carga API y pruebas en `test/widgets/filtro_categorias_test.dart`. |
| [Estalin34/IntegrativeActivityd1](https://github.com/Estalin34/IntegrativeActivityd1) | `feat/aporte-wilmer` · [PR #5](https://github.com/Estalin34/IntegrativeActivityd1/pull/5) (commit `6b616fd`) | `SnackBar` flotante de confirmación al cambiar tema claro/oscuro en `SettingsScreen` y etiqueta visual de versión `v1.0.0`. |

---

## Declaración de uso de Inteligencia Artificial

| Campo | Detalle |
| :--- | :--- |
| **¿Usó IA en esta actividad?** | Sí |
| **Herramientas utilizadas** | Google Gemini y Claude (Anthropic) |
| **Partes del trabajo** | **Código** (apoyo puntual en estructura de serialización JSON y pruebas de widget), **Investigación** (contraste de patrones `Provider` y `shared_preferences`) y **Documentación** (revisión de redacción técnica y ortografía). |
| **Para qué se usó** | Comprender el desacoplamiento de estado mediante `ChangeNotifierProvider`, diagnosticar `TimeoutException` en peticiones HTTP asíncronas y estructurar casos de prueba automatizados de widgets. |
| **Prompts principales** | 1) *"Explica cómo persistir una lista de objetos personalizados en Flutter usando `shared_preferences` y `dart:convert` dentro de un `ChangeNotifier`."* <br> 2) *"Cómo manejar un `TimeoutException` en el paquete `http` de Dart mostrando un estado de error con botón de reintento en Flutter."* <br> 3) *"Ejemplo de prueba de widget en Flutter usando `WidgetTester` para verificar etiquetas `Semantics` y eventos `onTap`."* |
| **Qué se modificó, corrigió o descartó** | Se ajustó el tiempo de espera HTTP de **10 s a 20 s** tras comprobar latencia real en ejecución; se adaptaron los campos de `Perfume.fromJson` al esquema real de la API; se descartó migrar a **Riverpod** o **Hive** para mantener consistencia con `Provider` y `shared_preferences`; y se redactaron manualmente todos los comentarios de revisión de código en los Pull Requests. |
| **Archivos con código asistido** | `lib/models/perfume_model.dart`, `lib/services/perfume_service.dart` y `test/widget_test.dart` (revisados, probados y adaptados íntegramente por el estudiante). |

**Declaración de veracidad y autoría:** Declaro que la información anterior es verdadera, que entiendo y puedo explicar todo el código y contenido que entrego, y que el trabajo refleja mi propio aprendizaje. Acepto que el docente verifique mi autoría.

**Wilmer Jesús Echeverría Echeverría** — 13 de diciembre de 2026