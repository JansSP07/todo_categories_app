import 'package:flutter/material.dart';
import '../models/todo_category.dart';

class CategoryCard extends StatelessWidget {
  final TodoCategory category;
  final VoidCallback onTap;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const CategoryCard({
    super.key,
    required this.category,
    required this.onTap,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        onTap: onTap,
        title: Text(category.name),
        subtitle: Text(
          // Muestra el resumen de tareas [cite: 667, 668, 669, 670]
          'Total: ${category.totalTodos}\n'
              'Pendientes: ${category.pendingTodos}\n'
              'Completados: ${category.completedTodos}',
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: const Icon(Icons.edit),
              onPressed: onEdit,
              tooltip: 'Editar categoría',
            ),
            IconButton(
              icon: const Icon(Icons.delete),
              onPressed: onDelete,
              tooltip: 'Eliminar categoría',
            ),
          ],
        ),
      ),
    );
  }
}