import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/todo_provider.dart';
import '../widgets/todo_list_item.dart';
import '../widgets/add_todo_bottom_sheet.dart';

/// Màn hình Todo sau khi refactor với Provider
/// 💡 KINH NGHIỆM: UI chỉ nên hiển thị data, không chứa logic
class TodoScreenRefactored extends StatefulWidget {
  const TodoScreenRefactored({super.key});

  @override
  State<TodoScreenRefactored> createState() => _TodoScreenRefactoredState();
}

class _TodoScreenRefactoredState extends State<TodoScreenRefactored> {
  @override
  void initState() {
    super.initState();
    // Load data khi màn hình khởi tạo
    // addPostFrameCallback: Đợi UI vẽ xong mới load (tránh lỗi)
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<TodoProvider>().loadTodos();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Todo List - Refactored'),
        backgroundColor: Colors.blue,
        actions: [
          // Menu 3 chấm góc phải
          PopupMenuButton<String>(
            onSelected: (value) {
              if (value == 'clear') {
                _showClearDialog();
              }
            },
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'clear',
                child: Text('🗑️ Xóa tất cả'),
              ),
            ],
          ),
        ],
      ),
      body: Consumer<TodoProvider>(
        // Consumer: Lắng nghe Provider, rebuild khi data thay đổi
        // 💡 CHỈ rebuild phần trong Consumer, không rebuild cả Scaffold
        builder: (context, todoProvider, child) {
          if (todoProvider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (todoProvider.todos.isEmpty) {
            return _buildEmptyState();
          }

          return Column(
            children: [
              // Statistics bar
              _buildStatistics(todoProvider),
              // Todo list
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(8),
                  itemCount: todoProvider.todos.length,
                  itemBuilder: (context, index) {
                    final todo = todoProvider.todos[index];
                    return TodoListItem(todo: todo); // Widget riêng biệt
                  },
                ),
              ),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddTodoSheet,
        icon: const Icon(Icons.add),
        label: const Text('Thêm task'),
      ),
    );
  }

  /// Hiển thị thống kê
  Widget _buildStatistics(TodoProvider provider) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _statItem('📝 Tổng', provider.totalTasks.toString()),
          _statItem('✅ Xong', provider.completedTasks.toString()),
          _statItem('⏳ Còn lại', provider.pendingTasks.toString()),
        ],
      ),
    );
  }

  Widget _statItem(String label, String value) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: TextStyle(color: Colors.grey[600]),
        ),
      ],
    );
  }

  /// Empty state - Khi chưa có task
  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.inbox, size: 100, color: Colors.grey[300]),
          const SizedBox(height: 16),
          Text(
            'Chưa có task nào',
            style: TextStyle(fontSize: 18, color: Colors.grey[600]),
          ),
          const SizedBox(height: 8),
          Text(
            'Nhấn nút "+" để thêm',
            style: TextStyle(color: Colors.grey[500]),
          ),
        ],
      ),
    );
  }

  /// Show bottom sheet để thêm task
  /// 💡 Bottom sheet UX tốt hơn Dialog cho mobile
  void _showAddTodoSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true, // Cho phép scroll khi bàn phím hiện
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => const AddTodoBottomSheet(),
    );
  }

  /// Confirm dialog xóa tất cả
  void _showClearDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('⚠️ Xác nhận'),
        content: const Text('Xóa tất cả tasks? Không thể hoàn tác!'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Hủy'),
          ),
          ElevatedButton(
            onPressed: () {
              context.read<TodoProvider>().clearAll();
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('✅ Đã xóa tất cả')),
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
