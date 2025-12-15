import 'package:flutter/material.dart';
import '../models/todo_item.dart';

class TodoListTile extends StatelessWidget {
  final TodoItem todo;
  final ValueChanged<bool?> onChanged;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const TodoListTile({
    super.key,
    required this.todo,
    required this.onChanged,
    required this.onEdit,
    required this.onDelete,
  });

  String _formatDate(DateTime? date) {
    if (date == null) return 'Sin fecha';
    return date.toLocal().toString().split(' ')[0]; // Formato AAAA-MM-DD
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Checkbox(
        value: todo.isDone,
        onChanged: onChanged, // Para cambiar el estado de completado
      ),
      title: Text(
        todo.title,
        style: TextStyle(
          // Tacha el texto si la tarea está completada [cite: 722]
          decoration: todo.isDone ? TextDecoration.lineThrough : TextDecoration.none,
        ),
      ),
      subtitle: Text('Fecha objetivo: ${_formatDate(todo.dueDate)}'),
      onTap: onEdit, // Al tocar se permite editar
      trailing: IconButton(
        icon: const Icon(Icons.delete),
        onPressed: onDelete, // Para eliminar la tarea
      ),
    );
  }
}