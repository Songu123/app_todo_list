# 🎓 HƯỚNG DẪN FLUTTER - TỪ JUNIOR ĐẾN SENIOR

## 📖 Mục lục
- [1. Cấu trúc project](#1-cấu-trúc-project)
- [2. So sánh setState vs Provider](#2-so-sánh-setstate-vs-provider)
- [3. Kinh nghiệm thực chiến](#3-kinh-nghiệm-thực-chiến)
- [4. Roadmap học Flutter](#4-roadmap-học-flutter)

---

## 1. Cấu trúc project

### ✅ Cấu trúc CHUẨN (Production-ready)
```
lib/
├── main.dart                    # Entry point
├── models/                      # Data models
│   └── todo_item.dart
├── providers/                   # State management
│   └── todo_provider.dart
├── screens/                     # Màn hình
│   └── todo_screen_refactored.dart
└── widgets/                     # Reusable widgets
    ├── todo_list_item.dart
    └── add_todo_bottom_sheet.dart
```

### ❌ Cấu trúc SAI (Code cũ)
```
lib/
└── main.dart  # Tất cả code trong 1 file → Khó maintain!
```

---

## 2. So sánh setState vs Provider

### Cách 1: setState (Code cũ - main.dart)
```dart
class _TodoScreenState extends State<TodoScreen> {
  List<String> _tasks = [];
  
  void _addTask() {
    setState(() {
      _tasks.add(text);  // ❌ Rebuild toàn bộ widget tree
    });
  }
}
```

**Vấn đề:**
- ❌ Rebuild toàn bộ Scaffold mỗi lần thêm task
- ❌ Không chia sẻ state giữa màn hình
- ❌ Logic + UI lẫn lộn
- ❌ Khó test

### Cách 2: Provider (Code mới)
```dart
// providers/todo_provider.dart
class TodoProvider extends ChangeNotifier {
  List<TodoItem> _todos = [];
  
  void addTodo(String title) {
    _todos.add(TodoItem(...));
    notifyListeners();  // ✅ Chỉ rebuild Consumer
  }
}

// screens/todo_screen_refactored.dart
Consumer<TodoProvider>(
  builder: (context, provider, child) {
    return ListView.builder(...);  // ✅ Chỉ rebuild list
  },
)
```

**Ưu điểm:**
- ✅ Chỉ rebuild phần cần thiết (tối ưu performance)
- ✅ Chia sẻ state giữa nhiều màn hình
- ✅ Tách biệt logic và UI
- ✅ Dễ test, dễ maintain

---

## 3. Kinh nghiệm thực chiến

### 🎯 Rule 1: Widget nhỏ = Performance tốt
```dart
// ❌ BAD: Widget lớn
class TodoScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.builder(
        itemBuilder: (context, index) {
          return Card(  // 100 dòng code ở đây...
            child: Column(
              children: [
                // Nhiều widget lồng nhau...
              ],
            ),
          );
        },
      ),
    );
  }
}

// ✅ GOOD: Tách widget nhỏ
class TodoScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.builder(
        itemBuilder: (context, index) {
          return TodoListItem(todo: todos[index]);  // Gọn!
        },
      ),
    );
  }
}
```

### 🎯 Rule 2: Luôn dispose Controller
```dart
class _MyWidgetState extends State<MyWidget> {
  final _controller = TextEditingController();
  
  @override
  void dispose() {
    _controller.dispose();  // ✅ QUAN TRỌNG: Tránh memory leak
    super.dispose();
  }
}
```

### 🎯 Rule 3: Const constructors để tối ưu
```dart
// ❌ BAD
Text('Hello')  // Tạo object mới mỗi lần rebuild

// ✅ GOOD
const Text('Hello')  // Reuse object cũ, không tạo mới
```

### 🎯 Rule 4: Async/Await cho I/O operations
```dart
// ❌ BAD: Blocking UI
void loadData() {
  final data = getDataFromDatabase();  // UI bị đơ!
}

// ✅ GOOD: Non-blocking
Future<void> loadData() async {
  final data = await getDataFromDatabase();  // UI vẫn mượt
}
```

### 🎯 Rule 5: Validation form
```dart
// ✅ GOOD: Dùng Form + Validator
final _formKey = GlobalKey<FormState>();

TextFormField(
  validator: (value) {
    if (value == null || value.isEmpty) {
      return 'Vui lòng nhập';
    }
    return null;
  },
)

// Submit
if (_formKey.currentState!.validate()) {
  // Submit data
}
```

---

## 4. Roadmap học Flutter

### Level 1: Junior (1-3 tháng)
- [ ] Widgets cơ bản (Container, Row, Column, Stack)
- [ ] StatelessWidget vs StatefulWidget
- [ ] setState() để quản lý state
- [ ] ListView, GridView
- [ ] Navigation (Navigator.push/pop)
- [ ] TextField, Form, Validation
- [ ] Assets (images, fonts)

### Level 2: Mid-level (3-6 tháng)
- [ ] State Management (Provider, Riverpod)
- [ ] Async/Await, Future, Stream
- [ ] API calls (http, dio)
- [ ] JSON parsing
- [ ] Local storage (SharedPreferences, Hive)
- [ ] Animations (AnimatedContainer, Hero)
- [ ] Custom widgets

### Level 3: Senior (6-12 tháng)
- [ ] BLoC pattern
- [ ] Dependency Injection (GetIt, Injectable)
- [ ] Testing (Unit, Widget, Integration)
- [ ] CI/CD (GitHub Actions, Codemagic)
- [ ] Performance optimization
- [ ] Platform channels (native code)
- [ ] Design patterns (Repository, Clean Architecture)

---

## 📊 Khi nào dùng State Management nào?

| App Size | Recommend | Lý do |
|----------|-----------|-------|
| 1-3 màn hình | `setState` | Đơn giản, không cần phức tạp |
| 5-10 màn hình | `Provider` | Dễ học, đủ mạnh |
| 10-20 màn hình | `Riverpod` | Provider cải tiến, an toàn hơn |
| >20 màn hình, team lớn | `BLoC` | Tách biệt rõ ràng, dễ test |

---

## 🔥 Tips chuyên nghiệp

### 1. Debug hiệu quả
```dart
// ✅ Dùng debugPrint thay vì print
debugPrint('User logged in: $userId');

// ✅ Dùng assert để check logic
assert(todos.length >= 0, 'Todos không được âm');

// ✅ Flutter DevTools để profile performance
```

### 2. Error handling
```dart
try {
  final data = await api.fetchData();
} on SocketException {
  // Lỗi mạng
} on HttpException {
  // Lỗi HTTP
} catch (e) {
  // Lỗi khác
  debugPrint('Error: $e');
}
```

### 3. Extension methods (Pro tip!)
```dart
// Tạo file: lib/utils/extensions.dart
extension StringExtension on String {
  String capitalize() {
    return '${this[0].toUpperCase()}${substring(1)}';
  }
}

// Dùng:
'hello'.capitalize() // 'Hello'
```

### 4. Theme management
```dart
// lib/theme/app_theme.dart
class AppTheme {
  static ThemeData lightTheme = ThemeData(
    primaryColor: Colors.blue,
    brightness: Brightness.light,
  );
  
  static ThemeData darkTheme = ThemeData(
    primaryColor: Colors.blueGrey,
    brightness: Brightness.dark,
  );
}
```

---

## 🚀 Bài tập thực hành

### Bài 1: Thêm filter (Easy)
- [ ] Thêm tabs: All, Active, Completed
- [ ] Filter list theo tab đang chọn

### Bài 2: Dark mode (Medium)
- [ ] Thêm toggle dark/light mode
- [ ] Lưu preference vào SharedPreferences

### Bài 3: Search (Medium)
- [ ] Thêm search bar
- [ ] Filter list theo keyword

### Bài 4: Categories (Hard)
- [ ] Thêm category cho task (Work, Personal, Shopping)
- [ ] Filter theo category
- [ ] Màu sắc khác nhau cho mỗi category

### Bài 5: Reminder (Hard)
- [ ] Thêm datetime picker
- [ ] Local notification khi đến hạn
- [ ] Package: flutter_local_notifications

---

## 📚 Resources học thêm

### Official Docs
- [Flutter.dev](https://flutter.dev)
- [Dart.dev](https://dart.dev)

### YouTube Channels
- Flutter Official
- Reso Coder
- Code With Andrea

### Packages hay dùng
```yaml
dependencies:
  # State Management
  provider: ^6.0.0
  riverpod: ^2.0.0
  
  # Network
  dio: ^5.0.0
  http: ^1.0.0
  
  # Storage
  shared_preferences: ^2.0.0
  hive: ^2.0.0
  
  # UI
  flutter_svg: ^2.0.0
  cached_network_image: ^3.0.0
  
  # Utils
  intl: ^0.18.0  # Date formatting
  uuid: ^4.0.0   # Generate unique IDs
```

---

## 💬 Câu hỏi thường gặp

**Q: Khi nào dùng Stateless vs Stateful?**
A: Stateless cho UI tĩnh, Stateful cho UI thay đổi. Rule: Dùng Stateless trước, chỉ chuyển sang Stateful khi cần.

**Q: Provider hay BLoC?**
A: Provider cho app vừa/nhỏ. BLoC cho app lớn, team nhiều người.

**Q: Hot reload vs Hot restart?**
A: Hot reload giữ state, Hot restart reset state. Dùng reload khi sửa UI, restart khi sửa initState/main.

**Q: Khi nào dùng const?**
A: Mọi chỗ có thể! Const giúp Flutter reuse widget, tăng performance.

---

**🎯 Mục tiêu của em:**
- Tuần 1-2: Hiểu code mới (Provider pattern)
- Tuần 3-4: Làm 5 bài tập trên
- Tháng 2: Tự build 1 app hoàn chỉnh (Weather, News, Chat...)

**Hãy code mỗi ngày, em sẽ thành senior trong 1 năm! 💪**
