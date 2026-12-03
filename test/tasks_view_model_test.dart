import 'package:desarrollo_proyecto_flutter/features/tasks/presentation/tasks_view_model.dart';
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
}
