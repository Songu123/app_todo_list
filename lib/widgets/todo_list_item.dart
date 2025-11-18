import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/todo_item.dart';
import '../providers/todo_provider.dart';

/// Widget item trong list
/// 💡 KINH NGHIỆM: Tách widget nhỏ giúp:
/// - Code dễ đọc, dễ maintain
/// - Rebuild chỉ item cần thiết (không rebuild cả list)
/// - Dễ reuse (dùng lại ở màn khác)
class TodoListItem extends StatelessWidget {
  final TodoItem todo;

  const TodoListItem({
    super.key,
    required this.todo,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
      elevation: 2,
      child: ListTile(
        // Leading: Icon bên trái
        leading: Checkbox(
          value: todo.isCompleted,
          onChanged: (_) {
            context.read<TodoProvider>().toggleTodo(todo.id);
          },
          shape: const CircleBorder(), // Checkbox tròn (đẹp hơn vuông)
        ),
        
        // Title với style động
        title: Text(
          todo.title,
          style: TextStyle(
            decoration: todo.isCompleted
                ? TextDecoration.lineThrough // Gạch ngang khi xong
                : TextDecoration.none,
            color: todo.isCompleted ? Colors.grey : Colors.black,
          ),
        ),
        
        // Subtitle: Hiển thị thời gian
        subtitle: Text(
          _formatDate(todo.createdAt),
          style: TextStyle(fontSize: 12, color: Colors.grey[600]),
        ),
        
        // Trailing: Các action bên phải
        trailing: Row(
          mainAxisSize: MainAxisSize.min, // Chỉ chiếm không gian cần thiết
          children: [
            // Nút edit
            IconButton(
              icon: const Icon(Icons.edit, color: Colors.blue, size: 20),
              onPressed: () => _showEditDialog(context),
            ),
            // Nút delete
            IconButton(
              icon: const Icon(Icons.delete, color: Colors.red, size: 20),
              onPressed: () => _showDeleteDialog(context),
            ),
          ],
        ),
        
        // Tap để toggle (UX tốt hơn)
        onTap: () {
          context.read<TodoProvider>().toggleTodo(todo.id);
        },
      ),
    );
  }

  /// Format DateTime sang dạng dễ đọc
  /// 💡 Trong production: dùng package intl cho đa ngôn ngữ
  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final diff = now.difference(date);

    if (diff.inDays == 0) {
      return 'Hôm nay ${date.hour}:${date.minute.toString().padLeft(2, '0')}';
    } else if (diff.inDays == 1) {
      return 'Hôm qua';
    } else if (diff.inDays < 7) {
      return '${diff.inDays} ngày trước';
    } else {
      return '${date.day}/${date.month}/${date.year}';
    }
  }

  /// Dialog edit task
  void _showEditDialog(BuildContext context) {
    final controller = TextEditingController(text: todo.title);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('✏️ Sửa task'),
        content: TextField(
          controller: controller,
          autofocus: true, // Tự động focus vào ô input
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
            hintText: 'Nhập tiêu đề mới',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Hủy'),
          ),
          ElevatedButton(
            onPressed: () {
              if (controller.text.trim().isNotEmpty) {
                context.read<TodoProvider>().updateTodo(
                      todo.id,
                      controller.text.trim(),
                    );
                Navigator.pop(context);
              }
            },
            child: const Text('Lưu'),
          ),
        ],
      ),
    );
  }

  /// Dialog xác nhận xóa
  void _showDeleteDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('🗑️ Xóa task'),
        content: Text('Xóa "${todo.title}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Hủy'),
          ),
          ElevatedButton(
            onPressed: () {
              context.read<TodoProvider>().deleteTodo(todo.id);
              Navigator.pop(context);
              // Snackbar thông báo đã xóa
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('✅ Đã xóa task'),
                  duration: Duration(seconds: 2),
                ),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Xóa'),
          ),
        ],
      ),
    );
  }
}
