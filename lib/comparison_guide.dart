/// ⚠️ FILE NÀY CHỈ ĐỂ HỌC - KHÔNG CHẠY ĐƯỢC!
/// So sánh cách viết setState (Junior) vs Provider (Senior)

// ============================================================================
// CÁCH 1: setState - JUNIOR LEVEL
// ============================================================================

class TodoScreenOldWay extends StatefulWidget {
  const TodoScreenOldWay({super.key});

  @override
  State<TodoScreenOldWay> createState() => _TodoScreenOldWayState();
}

class _TodoScreenOldWayState extends State<TodoScreenOldWay> {
  // ❌ VẤN ĐỀ 1: State nằm trong widget, không share được
  final List<String> _tasks = [];
  final TextEditingController _controller = TextEditingController();

  // ❌ VẤN ĐỀ 2: Logic + UI lẫn lộn
  void _addTask() {
    if (_controller.text.isNotEmpty) {
      setState(() {
        // ❌ VẤN ĐỀ 3: setState rebuild TOÀN BỘ widget tree
        // Ví dụ: 100 tasks, thêm 1 task → rebuild cả 100 items!
        _tasks.add(_controller.text);
        _controller.clear();
      });
      _saveTasks();
    }
  }

  // ❌ VẤN ĐỀ 4: Logic business nằm trong State class
  Future<void> _saveTasks() async {
    // Code lưu storage...
  }

  @override
  Widget build(BuildContext context) {
    // ❌ VẤN ĐỀ 5: Mọi thứ trong 1 widget khổng lồ
    return Scaffold(
      appBar: AppBar(title: const Text('Old Way')),
      body: Column(
        children: [
          // Input area
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: 'Nhập task...',
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: _addTask,
                  child: const Text('Add'),
                ),
              ],
            ),
          ),
          // List
          Expanded(
            child: ListView.builder(
              itemCount: _tasks.length,
              itemBuilder: (context, index) {
                // ❌ VẤN ĐỀ 6: UI item phức tạp nằm trực tiếp trong builder
                return ListTile(
                  title: Text(_tasks[index]),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () {
                      setState(() {
                        // ❌ Lại rebuild toàn bộ!
                        _tasks.removeAt(index);
                      });
                      _saveTasks();
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// CÁCH 2: Provider - SENIOR LEVEL
// ============================================================================

// BƯỚC 1: Tạo Model class riêng
// ✅ Model = Data structure rõ ràng, type-safe
class TodoItem {
  final String id;
  String title;
  bool isCompleted;
  DateTime createdAt;

  TodoItem({
    required this.id,
    required this.title,
    this.isCompleted = false,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  // ✅ Serialize/Deserialize để lưu storage
  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'isCompleted': isCompleted,
    'createdAt': createdAt.toIso8601String(),
  };

  factory TodoItem.fromJson(Map<String, dynamic> json) => TodoItem(
    id: json['id'],
    title: json['title'],
    isCompleted: json['isCompleted'],
    createdAt: DateTime.parse(json['createdAt']),
  );
}

// BƯỚC 2: Tạo Provider class (Business Logic Layer)
// ✅ Tách biệt logic khỏi UI
class TodoProvider extends ChangeNotifier {
  List<TodoItem> _todos = [];
  
  // ✅ Getter: Encapsulation, không cho sửa list từ bên ngoài
  List<TodoItem> get todos => _todos;
  
  // ✅ Computed properties
  int get totalTasks => _todos.length;
  int get completedTasks => _todos.where((t) => t.isCompleted).length;

  void addTodo(String title) {
    final newTodo = TodoItem(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title.trim(),
    );
    _todos.add(newTodo);
    
    // ✅ notifyListeners() thông báo cho Consumer
    // CHỈ Consumer rebuild, không rebuild toàn app!
    notifyListeners();
    _saveTodos();
  }

  void deleteTodo(String id) {
    _todos.removeWhere((todo) => todo.id == id);
    notifyListeners();
    _saveTodos();
  }

  void toggleTodo(String id) {
    final index = _todos.indexWhere((todo) => todo.id == id);
    if (index != -1) {
      _todos[index].isCompleted = !_todos[index].isCompleted;
      notifyListeners();
      _saveTodos();
    }
  }

  Future<void> _saveTodos() async {
    // Code lưu storage...
  }
}

// BƯỚC 3: UI Widget (Presentation Layer)
// ✅ Widget KHÔNG chứa logic, chỉ hiển thị data
class TodoScreenNewWay extends StatelessWidget {
  const TodoScreenNewWay({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('New Way - Provider')),
      body: Column(
        children: [
          // ✅ Statistics widget riêng
          const TodoStatistics(),
          
          // ✅ Consumer: CHỈ rebuild phần này khi data thay đổi
          Expanded(
            child: Consumer<TodoProvider>(
              builder: (context, todoProvider, child) {
                if (todoProvider.todos.isEmpty) {
                  return const EmptyState(); // ✅ Widget riêng
                }
                
                return ListView.builder(
                  itemCount: todoProvider.todos.length,
                  itemBuilder: (context, index) {
                    final todo = todoProvider.todos[index];
                    // ✅ Item widget riêng
                    return TodoListItem(todo: todo);
                  },
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddDialog(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showAddDialog(BuildContext context) {
    // ✅ Bottom sheet riêng
    showModalBottomSheet(
      context: context,
      builder: (context) => const AddTodoBottomSheet(),
    );
  }
}

// ✅ Widget riêng cho list item
class TodoListItem extends StatelessWidget {
  final TodoItem todo;
  
  const TodoListItem({super.key, required this.todo});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Checkbox(
          value: todo.isCompleted,
          onChanged: (_) {
            // ✅ Gọi Provider để update
            // CHỈ rebuild TodoListItem này, không rebuild toàn list!
            context.read<TodoProvider>().toggleTodo(todo.id);
          },
        ),
        title: Text(
          todo.title,
          style: TextStyle(
            decoration: todo.isCompleted 
              ? TextDecoration.lineThrough 
              : null,
          ),
        ),
        trailing: IconButton(
          icon: const Icon(Icons.delete),
          onPressed: () {
            context.read<TodoProvider>().deleteTodo(todo.id);
          },
        ),
      ),
    );
  }
}

// ============================================================================
// SO SÁNH HIỆU NĂNG
// ============================================================================

/*
SCENARIO: App có 100 tasks, user thêm 1 task mới

❌ setState (Old Way):
1. setState() gọi
2. build() của _TodoScreenOldWayState chạy lại
3. Scaffold rebuild
4. AppBar rebuild (không cần!)
5. Column rebuild
6. Padding rebuild
7. Row rebuild
8. TextField rebuild (mất focus!)
9. ElevatedButton rebuild
10. ListView.builder rebuild
11. TẤT CẢ 100 ListTile rebuild (chỉ cần 1!)
➡️ TOTAL: ~115 widgets rebuild

✅ Provider (New Way):
1. addTodo() gọi
2. notifyListeners() gọi
3. Consumer<TodoProvider> rebuild
4. ListView.builder rebuild
5. CHỈ 1 ListTile mới được build
➡️ TOTAL: ~3 widgets rebuild

⚡ PERFORMANCE: Provider nhanh hơn 38x!
*/

// ============================================================================
// SO SÁNH MÃ NGUỒN
// ============================================================================

/*
📊 Metrics:

setState (Old Way):
- Lines of code: 150 (tất cả trong 1 file)
- Widgets count: 1 file
- Testability: ❌ Khó test (logic + UI lẫn lộn)
- Reusability: ❌ Không reuse được
- Maintainability: ❌ Khó sửa (tìm code mỏi mắt)

Provider (New Way):
- Lines of code: 200 (nhưng chia 5 files)
- Widgets count: 5 files riêng biệt
- Testability: ✅ Dễ test (mock Provider)
- Reusability: ✅ Mọi widget reuse được
- Maintainability: ✅ Dễ tìm, dễ sửa
*/

// ============================================================================
// KHI NÀO DÙNG setState?
// ============================================================================

/*
✅ DÙNG setState KHI:
1. Widget nhỏ, độc lập (ví dụ: Counter button)
2. State chỉ dùng trong 1 widget (không share)
3. App đơn giản (1-3 màn hình)

❌ KHÔNG DÙNG setState KHI:
1. App có nhiều màn hình (>3)
2. Cần share state giữa widgets
3. Logic phức tạp (API calls, business rules)
4. Team nhiều người (khó maintain)
*/

// ============================================================================
// BEST PRACTICES - KINH NGHIỆM THỰC CHIẾN
// ============================================================================

/*
🎯 Rule 1: Separation of Concerns
- Model: Data structure
- Provider: Business logic
- Screen: Layout
- Widget: Reusable components

🎯 Rule 2: Single Responsibility
Mỗi class chỉ làm 1 việc:
- TodoItem: Chỉ lưu data
- TodoProvider: Chỉ quản lý todos
- TodoListItem: Chỉ hiển thị 1 todo

🎯 Rule 3: DRY (Don't Repeat Yourself)
Tạo widget riêng thay vì copy-paste code

🎯 Rule 4: Immutability
Không sửa object trực tiếp, tạo object mới:
// ❌ BAD
todo.title = 'New title';

// ✅ GOOD
final updatedTodo = todo.copyWith(title: 'New title');

🎯 Rule 5: Error Handling
Luôn có try-catch cho async operations:
try {
  await saveTodos();
} catch (e) {
  debugPrint('Error: $e');
  // Show error to user
}
*/

// ============================================================================
// BÀI TẬP THỰC HÀNH
// ============================================================================

/*
1. Convert code cũ (setState) sang Provider
2. Thêm search functionality
3. Thêm filter (All/Active/Completed)
4. Thêm categories
5. Thêm sort (by date, by name)

Sau khi làm xong, so sánh:
- Số dòng code
- Số lần rebuild (dùng Flutter DevTools)
- Thời gian implement
*/
