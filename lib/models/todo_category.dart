import 'todo_item.dart';

class TodoCategory {
  final String id;
  String name;
  final List<TodoItem> todos;

  TodoCategory({
    required this.id,
    required this.name,
    List<TodoItem>? todos,
  }) : todos = todos ?? [];

  // Propiedades calculadas para resúmenes
  int get totalTodos => todos.length; // Tareas totales [cite: 524]
  int get completedTodos => todos.where((t) => t.isDone).length; // Tareas completadas [cite: 525]
  int get pendingTodos => todos.where((t) => !t.isDone).length; // Tareas pendientes [cite: 526]
}