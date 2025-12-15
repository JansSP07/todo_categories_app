import 'package:flutter/foundation.dart';
import '../models/todo_category.dart';
import '../models/todo_item.dart';

class TodoProvider with ChangeNotifier {
  final List<TodoCategory> _categories = []; // Lista privada de categorías [cite: 538]

  List<TodoCategory> get categories => List.unmodifiable(_categories); // Versión inmutable [cite: 540]

  // Obtener una categoría por id [cite: 541]
  TodoCategory? getCategoryById(String id) {
    try {
      return _categories.firstWhere((c) => c.id == id);
    } catch (_) {
      return null;
    }
  }

  // CRUD de Categorías [cite: 551]
  void addCategory(String name) {
    final newCategory = TodoCategory(
      id: DateTime.now().millisecondsSinceEpoch.toString(), // ID único basado en tiempo [cite: 555]
      name: name,
    );
    _categories.add(newCategory);
    notifyListeners(); // Notifica a la UI que hay cambios [cite: 558]
  }

  void updateCategory(String id, String newName) {
    final category = getCategoryById(id);
    if (category != null) {
      category.name = newName;
      notifyListeners();
    }
  }

  void deleteCategory(String id) {
    _categories.removeWhere((c) => c.id == id);
    notifyListeners();
  }

  // CRUD de Todos [cite: 571, 572]
  void addTodo(String categoryId, String title, DateTime? dueDate) {
    final category = getCategoryById(categoryId);
    if (category != null) {
      final todo = TodoItem(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        title: title,
        dueDate: dueDate,
      );
      category.todos.add(todo);
      notifyListeners();
    }
  }

  void updateTodo(
      String categoryId,
      String todoId, {
        String? title,
        DateTime? dueDate,
        bool? isDone,
      }) {
    final category = getCategoryById(categoryId);
    if (category == null) return;

    final index = category.todos.indexWhere((t) => t.id == todoId);
    if (index == -1) return;

    final todo = category.todos[index];
    todo.title = title ?? todo.title;
    todo.dueDate = dueDate ?? todo.dueDate;
    if (isDone != null) {
      todo.isDone = isDone;
    }
    notifyListeners();
  }

  void deleteTodo(String categoryId, String todoId) {
    final category = getCategoryById(categoryId);
    if (category == null) return;

    category.todos.removeWhere((t) => t.id == todoId);
    notifyListeners();
  }
}