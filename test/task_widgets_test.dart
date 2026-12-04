import 'package:desarrollo_proyecto_flutter/features/tasks/presentation/task_form_screen.dart';
import 'package:desarrollo_proyecto_flutter/features/tasks/presentation/task_list_screen.dart';
import 'package:desarrollo_proyecto_flutter/features/tasks/presentation/tasks_view_model.dart';
import 'package:desarrollo_proyecto_flutter/features/tasks/domain/task.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'fake_task_repository.dart';

void main() {
  testWidgets('formulario pide un título obligatorio', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: TaskFormScreen()));
    await tester.tap(find.text('Guardar'));
    await tester.pump();

    expect(find.text('El título es obligatorio.'), findsOneWidget);
  });

  testWidgets('lista muestra estado vacío sin consultar internet', (
    tester,
  ) async {
    final model = TasksViewModel(FakeTaskRepository([]));
    await model.loadTasks();

    await tester.pumpWidget(
      ChangeNotifierProvider<TasksViewModel>.value(
        value: model,
        child: const MaterialApp(home: TaskListScreen()),
      ),
    );

    expect(find.text('Todavía no hay tareas para mostrar.'), findsOneWidget);
    expect(find.text('Actualizar'), findsOneWidget);
  });

  testWidgets('lista muestra mensaje de error y botón Reintentar', (
    tester,
  ) async {
    final model = TasksViewModel(FakeTaskRepository([], shouldFail: true));
    await model.loadTasks();

    await tester.pumpWidget(
      ChangeNotifierProvider<TasksViewModel>.value(
        value: model,
        child: const MaterialApp(home: TaskListScreen()),
      ),
    );

    expect(find.text('Revisa tu conexión a internet.'), findsOneWidget);
    expect(find.text('Reintentar'), findsOneWidget);
  });

  testWidgets('busca, filtra, muestra sin resultados y limpia filtros', (
    tester,
  ) async {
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
          title: 'Informe terminado',
          description: '',
          priority: 'Media',
          isCompleted: true,
          userId: 1,
        ),
      ]),
    );
    await model.loadTasks();

    await tester.pumpWidget(
      ChangeNotifierProvider<TasksViewModel>.value(
        value: model,
        child: const MaterialApp(home: TaskListScreen()),
      ),
    );

    await tester.enterText(find.byType(TextField), 'EXAM');
    await tester.pump();
    expect(find.text('Estudiar Examen'), findsOneWidget);
    expect(find.text('Informe terminado'), findsNothing);

    await tester.enterText(find.byType(TextField), 'zzzz');
    await tester.pump();
    expect(find.text('No hay resultados para estos filtros.'), findsOneWidget);

    await tester.tap(find.text('Limpiar filtros'));
    await tester.pump();
    expect(find.text('Estudiar Examen'), findsOneWidget);
    expect(find.text('Informe terminado'), findsOneWidget);
  });
}
