import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/todo_item.dart';

/// Provider class - Quản lý state của Todo List
/// Kế thừa ChangeNotifier để notify UI khi data thay đổi
/// 
/// 💡 KINH NGHIỆM: Provider giúp:
/// - Tách logic khỏi UI (clean code)
/// - Chia sẻ state giữa nhiều màn hình
/// - Dễ test (mock được)
class TodoProvider extends ChangeNotifier {
  List<TodoItem> _todos = [];
  bool _isLoading = false;

  // Getter: Truy cập data từ bên ngoài (read-only)
  List<TodoItem> get todos => _todos;
  bool get isLoading => _isLoading;

  // Computed properties - Tính toán từ data có sẵn
  int get totalTasks => _todos.length;
  int get completedTasks => _todos.where((t) => t.isCompleted).length;
  int get pendingTasks => _todos.where((t) => !t.isCompleted).length;

  /// Thêm task mới
  /// notifyListeners() = setState() trong Provider
  void addTodo(String title) {
    if (title.trim().isEmpty) return;

    final newTodo = TodoItem(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title.trim(),
    );

    _todos.add(newTodo);
    notifyListeners(); // Báo UI vẽ lại
    _saveTodos(); // Lưu xuống storage
  }

  /// Xóa task
  void deleteTodo(String id) {
    _todos.removeWhere((todo) => todo.id == id);
    notifyListeners();
    _saveTodos();
  }

  /// Toggle trạng thái hoàn thành
  void toggleTodo(String id) {
    final index = _todos.indexWhere((todo) => todo.id == id);
    if (index != -1) {
      _todos[index].isCompleted = !_todos[index].isCompleted;
      notifyListeners();
      _saveTodos();
    }
  }

  /// Sửa tiêu đề task
  void updateTodo(String id, String newTitle) {
    final index = _todos.indexWhere((todo) => todo.id == id);
    if (index != -1) {
      _todos[index].title = newTitle;
      notifyListeners();
      _saveTodos();
    }
  }

  /// Lưu vào SharedPreferences
  /// async/await: Xử lý bất đồng bộ (storage IO mất thời gian)
  Future<void> _saveTodos() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final todosJson = _todos.map((todo) => todo.toJson()).toList();
      await prefs.setString('todos', jsonEncode(todosJson));
    } catch (e) {
      debugPrint('❌ Lỗi lưu data: $e');
      // Trong production: gửi error lên Firebase Crashlytics
    }
  }

  /// Load từ SharedPreferences khi app khởi động
  Future<void> loadTodos() async {
    _isLoading = true;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      final todosString = prefs.getString('todos');

      if (todosString != null) {
        final List<dynamic> todosJson = jsonDecode(todosString);
        _todos = todosJson
            .map((json) => TodoItem.fromJson(json as Map<String, dynamic>))
            .toList();
      }
    } catch (e) {
      debugPrint('❌ Lỗi load data: $e');
      _todos = []; // Fallback: list rỗng nếu lỗi
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Clear tất cả tasks
  void clearAll() {
    _todos.clear();
    notifyListeners();
    _saveTodos();
  }
}
