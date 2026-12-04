import 'package:desarrollo_proyecto_flutter/features/tasks/presentation/tasks_view_model.dart';
import 'package:desarrollo_proyecto_flutter/features/tasks/domain/task.dart';
import 'package:flutter_test/flutter_test.dart';

import 'fake_task_repository.dart';

void main() {
  test('lista vacía después de cargar cero tareas', () async {
    final model = TasksViewModel(FakeTaskRepository([]));
    await model.loadTasks();

    expect(model.isEmpty, isTrue);
    expect(model.errorMessage, isNull);
  });

  test('guarda errorMessage cuando falla la consulta', () async {
    final model = TasksViewModel(FakeTaskRepository([], shouldFail: true));
    await model.loadTasks();

    expect(model.tasks, isEmpty);
    expect(model.errorMessage, 'Revisa tu conexión a internet.');
  });

  test(
    'busca por título sin distinguir mayúsculas y conserva tareas',
    () async {
      final model = TasksViewModel(
        FakeTaskRepository([
          const Task(
            id: 1,
            title: 'Estudiar Examen',
            description: '',
            priority: 'Alta',
            isCompleted: false,
            userId: 1,
          ),
          const Task(
            id: 2,
            title: 'Terminar informe',
            description: '',
            priority: 'Media',
            isCompleted: true,
            userId: 1,
          ),
        ]),
      );
      await model.loadTasks();

      model.setQuery('EXAM');

      expect(model.visibleTasks, hasLength(1));
      expect(model.visibleTasks.first.title, 'Estudiar Examen');
      expect(model.tasks, hasLength(2));
    },
  );

  test('combina texto y filtro de pendientes y permite limpiarlos', () async {
    final model = TasksViewModel(
      FakeTaskRepository([
        const Task(
          id: 1,
          title: 'Estudiar Examen',
          description: '',
          priority: 'Alta',
          isCompleted: false,
          userId: 1,
        ),
        const Task(
          id: 2,
          title: 'Examen final',
          description: '',
          priority: 'Media',
          isCompleted: true,
          userId: 1,
        ),
      ]),
    );
    await model.loadTasks();
    model.setQuery('examen');
    model.setOnlyPending(true);

    expect(model.visibleTasks, hasLength(1));
    expect(model.visibleTasks.first.isCompleted, isFalse);

    model.clearFilters();

    expect(model.query, isEmpty);
    expect(model.onlyPending, isFalse);
    expect(model.visibleTasks, hasLength(2));
  });
}
