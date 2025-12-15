import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/todo_provider.dart';
import '../widgets/category_card.dart';
import 'category_detail_screen.dart'; // Importar pantalla de detalle

class CategoryListScreen extends StatelessWidget {
  const CategoryListScreen({super.key});

  // Diálogo para crear o editar categorías [cite: 700]
  void _showCategoryDialog(BuildContext context, {String? categoryId, String? initialName}) {
    final TextEditingController controller = TextEditingController(text: initialName ?? '');
    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: Text(categoryId == null ? 'Nueva Categoría' : 'Editar Categoría'),
          content: TextField(
            controller: controller,
            decoration: const InputDecoration(labelText: 'Nombre de la categoría'),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancelar'),
            ),
            ElevatedButton(
              onPressed: () {
                final name = controller.text.trim();
                if (name.isEmpty) return;

                final provider = Provider.of<TodoProvider>(context, listen: false);
                if (categoryId == null) {
                  provider.addCategory(name); // Crear nueva [cite: 704]
                } else {
                  provider.updateCategory(categoryId, name); // Editar existente
                }
                Navigator.of(context).pop();
              },
              child: const Text('Guardar'),
            ),
          ],
        );
      },
    );
  }

  // Diálogo de confirmación para eliminar categoría [cite: 705]
  void _confirmDeleteCategory(BuildContext context, String categoryId) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Eliminar Categoría'),
        content: const Text('¿Estás seguro de eliminar esta categoría y todos sus Todos?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () {
              Provider.of<TodoProvider>(context, listen: false).deleteCategory(categoryId);
              Navigator.pop(context);
            },
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Escucha los cambios en TodoProvider para redibujar la lista [cite: 707]
    final provider = Provider.of<TodoProvider>(context);
    final categories = provider.categories;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mis Listas de Todos'),
      ),
      body: categories.isEmpty
          ? const Center(
        child: Text('No hay categorías aún. Agrega una con el botón +'),
      )
          : ListView.builder(
        itemCount: categories.length,
        itemBuilder: (ctx, index) {
          final category = categories[index];
          return CategoryCard(
            category: category,
            onTap: () {
              // Navega a la pantalla de detalle al tocar la tarjeta [cite: 693]
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (ctx) => CategoryDetailScreen(categoryId: category.id),
                ),
              );
            },
            onEdit: () => _showCategoryDialog(
              context,
              categoryId: category.id,
              initialName: category.name,
            ),
            onDelete: () => _confirmDeleteCategory(context, category.id),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showCategoryDialog(context), // Abrir diálogo para nueva categoría [cite: 714]
        child: const Icon(Icons.add),
      ),
    );
  }
}