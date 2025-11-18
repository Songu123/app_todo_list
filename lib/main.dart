import 'package:flutter/material.dart'; // Import thư viện UI cơ bản của Flutter
import 'package:provider/provider.dart'; // Import Provider cho state management
import 'providers/todo_provider.dart'; // Import TodoProvider
import 'screens/todo_screen_refactored.dart'; // Import màn hình refactored
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const MyApp()); // Chạy app, MyApp là root widget
}

class MyApp extends StatelessWidget {
  // Stateless: App cố định, không thay đổi
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // build(): Hàm vẽ UI, gọi mỗi khi cần redraw

    // 💡 KINH NGHIỆM: Wrap MaterialApp với ChangeNotifierProvider
    // Provider sẽ "provide" TodoProvider cho toàn bộ app
    // Mọi widget con có thể access qua context.read() hoặc context.watch()
    return ChangeNotifierProvider(
      create: (context) => TodoProvider(), // Tạo instance TodoProvider
      child: MaterialApp(
        // MaterialApp: Khung app theo style Google (Material Design)
        title: 'Todo List App - Provider', // Tên app
        theme: ThemeData(
          // Theme: Màu sắc, font...
          primarySwatch: Colors.blue,
          useMaterial3: true, // Material 3 design (mới nhất)
        ),
        home: const TodoScreenRefactored(), // Dùng màn hình refactored
        debugShowCheckedModeBanner: false, // Tắt banner DEBUG
      ),
    );
  }
}

// ============================================================================
// 📝 CODE CŨ DƯỚI ĐÂY - ĐỂ EM SO SÁNH CÁCH VIẾT setState vs Provider
// ============================================================================
// 💡 Nhận xét:
// - Code cũ: Logic + UI lẫn lộn trong 1 file
// - Code mới: Tách riêng Model, Provider, Screen, Widget
// - Production: LUÔN tổ chức code như code mới!
// ============================================================================

class TodoScreen extends StatefulWidget {
  // Stateful: Màn hình Todo có state (danh sách task thay đổi)
  const TodoScreen({super.key});

  @override
  State<TodoScreen> createState() => _TodoScreenState(); // Tạo state riêng (dấu _ là private)
}

class _TodoScreenState extends State<TodoScreen> {
  // State class: Nơi lưu data và logic
  final List<String> _tasks =
      []; // List<String>: Mảng lưu task (empty ban đầu), private
  final TextEditingController _controller =
      TextEditingController(); // Controller: Quản lý text input

  void _addTask() {
    // Function: Thêm task khi nhấn nút
    if (_controller.text.isNotEmpty) {
      // Check text không rỗng
      setState(() {
        // setState(): Báo Flutter "data thay đổi, vẽ lại UI nhé!"
        _tasks.add(_controller.text); // Add text vào list
        _controller.clear(); // Xóa ô input sau khi add
      });
      _saveTasks(); // Lưu lại danh sách sau khi thêm
    }
  }

  Future<void> _saveTasks() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
      'tasks',
      _tasks,
    ); //Lưu list dưới key 'tasks' (JSON tự động)
  }

  Future<void> _loadTasks() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String>? savedTasks = prefs.getStringList('tasks');
    if (savedTasks != null) {
      setState(() {
        _tasks.clear(); //Xoá list cữ
        _tasks.addAll(savedTasks); //Thêm tất cả các tasks lưu
      });
    }
  }

  @override
  void initState() {
    super.initState();
    _loadTasks(); //Đọc data ngay khi màn hình hiện
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Scaffold: "Bộ khung" màn hình (app bar, body...)
      appBar: AppBar(
        // AppBar: Thanh trên cùng
        title: const Text('My Todo List'), // Text widget: Hiển thị text
        backgroundColor: Colors.blue,
      ),
      body: Column(
        // Column: Xếp widget theo chiều dọc (như stack thẻ)
        children: [
          Padding(
            // Padding: Thêm khoảng trắng xung quanh
            padding: const EdgeInsets.all(16.0), // All: 16px mọi bên
            child: Row(
              // Row: Xếp ngang (input + nút)
              children: [
                Expanded(
                  // Expanded: Chiếm hết không gian còn lại
                  child: TextField(
                    // TextField: Ô nhập text
                    controller: _controller, // Gắn controller để đọc text
                    decoration: const InputDecoration(
                      // Decoration: Style ô input
                      border: OutlineInputBorder(),
                      hintText: 'Nhập task mới...',
                    ),
                  ),
                ),
                const SizedBox(width: 8), // Khoảng cách giữa input và nút
                ElevatedButton(
                  // ElevatedButton: Nút bấm nổi
                  onPressed: _addTask, // Khi nhấn, gọi function add
                  child: const Text('Add'),
                ),
              ],
            ),
          ),
          Expanded(
            // Expanded: Chiếm hết chiều cao còn lại cho list
            child: ListView.builder(
              // ListView.builder: List thông minh (chỉ vẽ item hiện tại, tiết kiệm RAM)
              itemCount: _tasks.length, // Số lượng item = độ dài list
              itemBuilder: (context, index) {
                // itemBuilder: Hàm tạo từng item (index từ 0)
                return ListTile(
                  // ListTile: Item list chuẩn (text, icon...)
                  title: Text(_tasks[index]),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () => _showDeleteDialog(index),
                  ),
                  onLongPress: () => _showDeleteDialog(index),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void _deleteTask(int index) {
    setState(() {
      _tasks.removeAt(index);
    });
    _saveTasks();
  }

  void _showDeleteDialog(int index) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Xóa Task'),
          content: const Text('Bạn có chắc chắn muốn xóa task này không?'),
          actions: [
            TextButton(
              child: const Text('Hủy'),
              onPressed: () {
                Navigator.of(context).pop(); // Đóng dialog
              },
            ),
            TextButton(
              child: const Text('Xóa', style: TextStyle(color: Colors.red)),
              onPressed: () {
                _deleteTask(index); // Xóa task
                Navigator.of(context).pop(); // Đóng dialog
              },
            ),
          ],
        );
      },
    );
  }
}
