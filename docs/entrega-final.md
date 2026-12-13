# Presentación escrita de TaskFlow

## 1. Proyecto
- **Repositorio:** https://github.com/frankMontece/Desarrollo-Proyecto-Flutter
- **APK:** Disponible en `build/app/outputs/flutter-apk/app-release.apk` (y adjunto en la entrega de la plataforma).
- **Problema que resuelve:** Permite a estudiantes organizar sus actividades académicas diarias, diferenciar pendientes de tareas completadas y consultar o gestionar sus registros desde una aplicación móvil tolerante a fallos de conexión.
- **Usuario objetivo:** Estudiante universitario que planifica y da seguimiento a sus entregas semanales.
- **Historial:** El repositorio remoto cuenta con el historial incremental de commits desarrollados a lo largo de las sesiones del curso (al menos 16 commits verificables en GitHub).

## 2. Resultado de la aplicación

![Listado remoto de tareas](capturas/01-lista.png)
*Figura 1: Pantalla principal mostrando las tareas obtenidas desde la API REST junto con los controles de búsqueda por título y filtrado por estado.*

![Detalle de una tarea](capturas/02-detalle.png)
*Figura 2: Vista de detalle accesible por parámetro `:id`, exhibiendo descripción, prioridad, estado actual y acciones de actualización o eliminación.*

![Formulario y validación](capturas/03-formulario.png)
*Figura 3: Formulario de creación (`/new`) con validación de longitud mínima en el título, selector de prioridad y fecha límite opcional.*

![Error recuperable y Reintentar](capturas/04-error.png)
*Figura 4: Manejo controlado ante pérdida de conexión a internet, informando al usuario mediante `TaskFailure` y permitiendo recuperar los datos con el botón Reintentar.*

## 3. Cómo funciona
- **Arquitectura:** `View (Screens/Widgets)` -> `ViewModel (ChangeNotifier + Provider)` -> `Repository (Remote/Local)` -> `TaskApiService (Dio)` -> `API REST`, con enrutamiento declarativo mediante `GoRouter` y persistencia ligera en `SharedPreferencesAsync`.
- **API y endpoint utilizado:** `https://jsonplaceholder.typicode.com/todos` mediante los métodos `GET /todos?userId=<id>` (consulta filtrada), `POST /todos` (creación), `PATCH /todos/:id` (actualización) y `DELETE /todos/:id` (eliminación).
- **Flujo comprobado:** Consulta remota inicial con estados explícitos (carga, éxito, vacío, error), navegación hacia `/task/:id`, creación validada en `/new`, edición/eliminación con confirmación y recuperación ante fallos de red sin reiniciar la app.
- **Pruebas:** `flutter analyze` finaliza con `No issues found!` y `flutter test` aprueba la suite de pruebas unitarias y de widgets (`All tests passed!`) utilizando `FakeTaskRepository` sin depender de conexión a internet.
- **Limitación conocida:** JSONPlaceholder es una API pública de pruebas que simula las operaciones de escritura (`POST`, `PATCH`, `DELETE` devolviendo códigos `200`/`201`), pero no persiste los cambios en su servidor; al recargar la lista con `GET` se recuperan los datos originales. Asimismo, las preferencias locales (`user_name`) almacenan únicamente configuración no sensible.
