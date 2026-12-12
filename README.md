# Brisa d' Essència

Aplicación móvil y web desarrollada en Flutter para explorar un catálogo de perfumería de autor, consultar notas y detalles de cada fragancia, gestionar favoritos con persistencia local y registrar reservas personalizadas.

---

## Datos del autor

| Campo | Detalle |
| :--- | :--- |
| **Estudiante** | Wilmer [Tus Apellidos] |
| **Usuario de GitHub** | `@[tu-usuario-github]` |
| **Institución** | Universidad Ecotec |
| **Asignatura** | Programación para Dispositivos Móviles (Programación IV) |
| **Docente** | Gregorio Cruz |
| **Colaboradores** | `@[usuario-companero-1]`, `@[usuario-companero-2]` |

---

## Capturas de las pantallas principales

| Catálogo principal | Detalle de fragancia | Favoritos persistentes | Formulario de reserva |
| :---: | :---: | :---: | :---: |
| ![Catálogo](docs/screenshots/home.png) | ![Detalle](docs/screenshots/detail.png) | ![Favoritos](docs/screenshots/favorites.png) | ![Reserva](docs/screenshots/form.png) |

---

## Funcionalidades implementadas

* **Catálogo dinámico y búsqueda (R1, R4):** Cuadrícula responsiva (`GridView.builder`) con tarjetas personalizadas (`PerfumeCard`) y filtrado en tiempo real por nombre o marca.
* **Orden del catálogo:** Selector con `ChoiceChip` para ordenar los resultados por relevancia, menor o mayor precio y mejor calificación; se combina con la búsqueda.
* **Navegación y detalle de producto (R1):** Paso tipado de objetos `Perfume` hacia la pantalla de detalle con calificación, precio, descripción y acceso directo a reserva.
* **Consumo asíncrono de API REST (R2, R3):** Peticiones HTTP mediante `PerfumeService` (`async/await`, `Future` y control de `timeout`) deserializadas hacia el modelo `Perfume` con *null safety*.
* **Manejo de estados de carga y error (R5):** Indicador visual de carga (`CircularProgressIndicator`), pantalla informativa ante fallos de red y botón funcional **Reintentar**.
* **Persistencia local y tema adaptable (R6):** Almacenamiento local de fragancias favoritas y preferencia de tema claro/oscuro mediante `shared_preferences`.
* **Formulario de reserva con validación (R7):** Formulario controlado con `Form` y `TextFormField` con reglas de validación para nombre del cliente, correo electrónico y cantidad de unidades.
* **Arquitectura modular (R8):** Código organizado en `models/`, `services/`, `providers/`, `screens/`, `widgets/` y `theme/`, sin advertencias en `flutter analyze`.

---

## Tecnologías y paquetes utilizados

* **Lenguaje y Framework:** Dart & Flutter SDK
* **`http`:** Consumo de servicios REST y manejo de respuestas JSON.
* **`provider`:** Gestión de estado reactivo compartida entre pantallas.
* **`shared_preferences`:** Persistencia local de favoritos y configuración de tema.
* **`material_ui`:** Componentes de interfaz de usuario bajo Material Design.
* **`flutter_launcher_icons`:** Generación de íconos adaptativos de aplicación y *favicon* web.

---

## Instrucciones para clonar y ejecutar el proyecto

1. **Clonar el repositorio:**
   ```bash
   git clone [https://github.com/](https://github.com/)[tu-usuario-github]/[nombre-del-repositorio].git
   cd [nombre-del-repositorio]