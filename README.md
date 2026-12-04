# TaskFlow (`desarrollo_proyecto_flutter`)

Aplicación móvil desarrollada en **Flutter** para organizar actividades académicas. TaskFlow consulta tareas desde una API REST, permite buscarlas y filtrarlas, gestionar su ciclo de vida y guardar una preferencia local en el dispositivo.

---

## Problema y usuario objetivo

- **Problema:** Organizar entregas y actividades académicas, distinguiendo las tareas pendientes de las completadas y recibiendo mensajes claros ante fallos de red.
- **Usuario objetivo:** Estudiante universitario que planifica y da seguimiento a sus pendientes semanales desde un dispositivo móvil.

---

## Requisitos previos

- **Flutter SDK** con una versión de Dart compatible con la restricción del proyecto (`^3.13.7`).
- **Android SDK**, configurado mediante Android Studio o las herramientas de línea de comandos.
- **Emulador Android (AVD)** o dispositivo físico con depuración USB habilitada.

---

## Instalación y ejecución

1. Clona el repositorio y entra a la carpeta del proyecto:
   ```bash
   git clone https://github.com/frankMontece/Desarrollo-Proyecto-Flutter.git
   cd Desarrollo-Proyecto-Flutter
   ```
2. Descarga las dependencias:
   ```bash
   flutter pub get
   ```
3. Inicia la aplicación en un emulador o dispositivo conectado:
   ```bash
   flutter run
   ```

---

## Arquitectura del proyecto

TaskFlow organiza la aplicación con **MVVM (Model–View–ViewModel)** y el patrón **Repository**. `Provider` expone el `TasksViewModel` a las vistas y `GoRouter` administra la navegación declarativa:

```text
Vistas ──▶ TasksViewModel (ChangeNotifier) ──▶ TaskRepository ──▶ RemoteTaskRepository ──▶ TaskApiService (Dio) ──▶ API REST
```

### Estructura de `lib/`

- `lib/main.dart`: punto de entrada; crea el cliente remoto, el repositorio y el `TasksViewModel`.
- `lib/app/taskflow_app.dart`: configura `MaterialApp.router` y las rutas `/`, `/new`, `/settings` y `/task/:id`.
- `lib/core/`: tema, manejo de fallos (`TaskFailure`), preferencias y pantalla de configuración.
- `lib/features/tasks/domain/task.dart`: modelo `Task`, lectura desde JSON y método `copyWith`.
- `lib/features/tasks/data/`: contrato `TaskRepository`, implementación remota, respaldo local y cliente HTTP basado en Dio.
- `lib/features/tasks/presentation/`: `TasksViewModel`, listado, detalle, formulario y controles de búsqueda.
- `test/`: pruebas del modelo, ViewModel y widgets con un repositorio falso en memoria.

---

## Funcionalidades

- **Listado y detalle:** muestra título, prioridad y estado; cada tarea permite consultar su descripción, usuario y acciones disponibles.
- **Creación:** `/new` valida que el título no esté vacío y tenga al menos 3 caracteres. Incluye descripción, prioridad y fecha límite opcional. Al guardar, envía la creación a la API.
- **Edición y eliminación:** permite editar el título y eliminar una tarea con confirmación.
- **Estado de tarea:** permite marcar una tarea como completada o pendiente.
- **Búsqueda y filtros:** busca por coincidencia parcial del título sin distinguir mayúsculas/minúsculas; el filtro **Solo pendientes** puede combinarse con el texto. **Limpiar filtros** restablece ambos controles.
- **Configuración:** `/settings` permite guardar el nombre del usuario localmente.
- **Accesibilidad:** los botones de icono de la barra superior tienen `tooltip`, y los iconos de estado anuncian su estado mediante una etiqueta semántica.
- **Errores y concurrencia:** los errores de red se traducen a mensajes para el usuario y se deshabilitan ciertas acciones de escritura mientras hay una petición en curso.

---

## API y limitaciones conocidas

- **URL base:** `https://jsonplaceholder.typicode.com`
- **Usuario configurado:** `userId=1`.
- **Endpoints utilizados:**
  - `GET /todos?userId=1`: carga las tareas del usuario.
  - `POST /todos`: simula la creación de una tarea.
  - `PATCH /todos/:id`: simula la edición del título.
  - `DELETE /todos/:id`: simula la eliminación de una tarea.
- **Mapeo:** se usan los campos `id`, `userId`, `title` y `completed` (mapeado a `isCompleted`). La API no ofrece descripción ni prioridad para estas tareas; el cliente asigna valores por defecto.
- **Persistencia simulada:** JSONPlaceholder responde a las operaciones de escritura, pero no conserva los cambios en el servidor. Al volver a consultar la lista se reciben los datos originales. El cambio de estado se actualiza en la memoria local del cliente y no envía una petición de escritura.
- **Preferencias locales:** el nombre guardado en configuración usa `SharedPreferencesAsync` bajo la clave `user_name`. Es un dato no sensible; no representa autenticación ni almacena credenciales o tokens.
- **Fecha límite:** el formulario permite seleccionar una fecha opcional, pero el modelo de tarea y la API actuales no la almacenan.

---

## Pruebas y calidad de código

Las pruebas usan `FakeTaskRepository`, por lo que no requieren conexión a internet:

```bash
# Formatear código y pruebas
dart format lib test

# Ejecutar análisis estático
flutter analyze

# Ejecutar pruebas unitarias y de widgets
flutter test
```

---

## Evidencias y capturas

Si deseas incluir capturas, guárdalas en `docs/capturas/` y enlázalas aquí. Ejemplos:

1. **Listado y filtros:** tareas, búsqueda, filtro de pendientes y botón para limpiar.
2. **Detalle y acciones:** información de una tarea, cambio de estado, edición y confirmación de eliminación.
3. **Formulario:** validación del título, selector de prioridad y fecha límite opcional.
4. **Estados de red:** carga, lista vacía y error con opción de reintento.
5. **Configuración:** nombre guardado en el dispositivo.
