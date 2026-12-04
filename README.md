# desarrollo_proyecto_flutter

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

## Alcance de TaskFlow

Problema: necesito organizar actividades académicas y saber cuáles faltan.
Usuario objetivo: estudiante que planifica entregas semanales.

### Historias de usuario y criterios de aceptación
1. Como estudiante, quiero listar mis tareas para ver qué debo hacer.
   Criterio: la lista muestra título, prioridad y estado de cada tarea.
2. Como estudiante, quiero abrir una tarea para leer su descripción.
   Criterio: al tocar una tarjeta aparece el detalle de la tarea elegida.
3. Como estudiante, quiero crear una tarea para registrar un pendiente.
   Criterio: el formulario guarda una tarea válida y la lista la muestra.
4. Como estudiante, quiero editar una tarea para corregir sus datos.
   Criterio: los cambios guardados aparecen en lista y detalle.
5. Como estudiante, quiero eliminar una tarea terminada para limpiar la lista.
   Criterio: después de confirmar, la tarea desaparece de la lista.

### Modelo de datos
Task: id (entero único), title (texto), description (texto),
priority (Alta, Media o Baja), isCompleted (verdadero/falso),
userId (entero que identifica al usuario de prueba).

### Contrato de API que necesitaremos a futuro
GET /tasks        listar tareas
GET /tasks/:id    consultar detalle
POST /tasks       crear tarea
PATCH /tasks/:id  actualizar tarea
DELETE /tasks/:id eliminar tarea

## API de tareas

- **Endpoint base:** `https://jsonplaceholder.typicode.com/todos`
- **Filtro aplicado:** Parámetro `userId=2` (obtiene únicamente las tareas del usuario seleccionado).
- **Campos recibidos de la API:** `id`, `userId`, `title` y `completed` (mapeado a `isCompleted`).
- **Valores completados por defecto en TaskFlow:** `description` ("Sin descripción (API)") y `priority` ("Sin prioridad (API)").
- **Persistencia:** La acción de marcar/desmarcar una tarea como completada actualiza únicamente la memoria local temporalmente; al reiniciar la app se vuelven a consultar los datos originales del servidor.

## Formulario de creación (Sesión 9)

- **Ruta declarativa:** `/new` renderiza `TaskFormScreen`.
- **Validaciones:** El campo título es obligatorio y exige un mínimo de 3 caracteres mediante `GlobalKey<FormState>` y `TextFormField.validator`.
- **Campos adicionales:** Descripción multilínea, selector de prioridad (`Alta`, `Media`, `Baja`) y selector de fecha límite opcional mediante `showDatePicker`.
- **Retorno de datos:** Al validar correctamente, `context.pop(draft)` devuelve una instancia de `TaskDraft` a `TaskListScreen`, mostrándose en un `SnackBar` previo a la integración `POST` de la siguiente sesión.
## Operaciones CRUD en TaskFlow (Sesión 10)

- **Crear (`POST /todos`):** Envía el título y el `userId` desde `TaskFormScreen` y añade la tarea confirmada al estado reactivo de la lista.
- **Actualizar (`PATCH /todos/:id`):** Permite modificar el título desde `TaskDetailScreen` mediante un diálogo controlado y sincroniza la vista.
- **Eliminar (`DELETE /todos/:id`):** Solicita confirmación mediante `AlertDialog` antes de ejecutar la petición y remover el elemento del listado.
- **Nota sobre persistencia:** JSONPlaceholder simula las operaciones de escritura (`HTTP 200 / 201`), pero no almacena los cambios de forma permanente en su servidor; al recargar la consulta `GET`, se recuperan los registros originales.

## Manejo de errores y concurrencia (Sesión 11)

- **Excepción de dominio (`TaskFailure`):** Traduce errores técnicos de `DioException` y `FormatException` en mensajes claros para el usuario sin exponer trazas de red en la interfaz.
- **Distinción de fallos:**
  - *Sin conexión:* `"Revisa tu conexión a internet."`
  - *Tiempo agotado (`connectionTimeout` / `receiveTimeout`):* `"El servidor tardó demasiado."`
  - *Respuesta HTTP de error (ej. `404` / `500`):* `"La API respondió con HTTP <código>."`
- **Protección de envíos (`isSaving`):** Deshabilita los botones de creación, edición y eliminación mientras una petición HTTP está en curso, evitando operaciones duplicadas.

## Pruebas automatizadas (Sesión 12)

El proyecto cuenta con pruebas unitarias y de widgets ejecutables sin conexión a internet mediante `flutter test`:
- **`test/task_model_test.dart`:** Verifica la deserialización de `Task.fromJson` y la asignación de valores por defecto.
- **`test/fake_task_repository.dart`:** Implementación en memoria de `TaskRepository` para simular éxito, lista vacía o fallos (`TaskFailure`).
- **`test/tasks_view_model_test.dart`:** Comprueba la transición de estados en `TasksViewModel` ante respuestas vacías y excepciones de red.
- **`test/task_widgets_test.dart`:** Valida el bloqueo de campos vacíos en `TaskFormScreen` y la renderización de los estados de vacío y error en `TaskListScreen`.

## Preferencias locales (Sesión 13)

- **Almacenamiento clave-valor:** Se utiliza `SharedPreferencesAsync` (`lib/core/user_preferences.dart`) bajo la clave `user_name` para recordar el nombre mostrado en `SettingsScreen` (`/settings`).
- **Alcance de seguridad:** Este mecanismo guarda únicamente una preferencia local no sensible en el dispositivo y no representa una sesión autenticada ni almacena credenciales o tokens.

## Búsqueda, filtros y accesibilidad (Sesión 14)

- **Lista derivada (`visibleTasks`):** Filtra dinámicamente por coincidencia parcial de texto (sin distinguir mayúsculas/minúsculas) y por estado (`Solo pendientes`) sin mutar la colección original cargada desde el repositorio.
- **Controles persistentes (`TaskSearchControls`):** Mantiene un `TextEditingController` activo para conservar el foco al escribir y permite restablecer tanto el texto como el filtro mediante **Limpiar filtros**.
- **Accesibilidad:** Todos los botones de icono cuentan con `tooltip` descriptivo y los iconos de estado incluyen `semanticLabel` para lectores de pantalla.
