# 🎓 CHÀO MỪNG EM ĐẾN VỚI FLUTTER!

Đây là project Todo App được thiết kế để **train thực tập sinh** từ Junior lên Senior.

---

## 📂 Cấu trúc project

```
lib/
├── main.dart                           # ✅ Entry point - Có 2 phiên bản code
│   ├── MyApp (Provider version)        # Code MỚI - Chuẩn production
│   └── TodoScreen (setState version)   # Code CŨ - Để học và so sánh
│
├── models/                             # ✅ Data models
│   └── todo_item.dart                  # Model class cho Todo
│
├── providers/                          # ✅ State management
│   └── todo_provider.dart              # Provider quản lý todos
│
├── screens/                            # ✅ Màn hình
│   └── todo_screen_refactored.dart     # Màn hình Todo (Provider version)
│
├── widgets/                            # ✅ Reusable widgets
│   ├── todo_list_item.dart             # Widget hiển thị 1 todo item
│   └── add_todo_bottom_sheet.dart      # Bottom sheet thêm todo
│
└── comparison_guide.dart               # 📖 So sánh setState vs Provider (chỉ để đọc)
```

---

## 📚 Tài liệu học tập

Anh đã chuẩn bị **3 tài liệu quan trọng** cho em:

### 1️⃣ **LEARNING_GUIDE.md** - Lộ trình học Flutter
- Cấu trúc project chuẩn
- So sánh setState vs Provider
- Kinh nghiệm thực chiến
- Roadmap từ Junior → Senior
- Bài tập thực hành

👉 **ĐỌC ĐẦU TIÊN!**

### 2️⃣ **CHEAT_SHEET.md** - Tra cứu nhanh
- Widgets cơ bản (Container, Row, Column...)
- Input widgets (TextField, Checkbox...)
- Navigation
- Dialogs & BottomSheets
- Async/Await
- Performance tips
- Essential packages

👉 **Bookmark để tra cứu khi code!**

### 3️⃣ **comparison_guide.dart** - So sánh code chi tiết
- Cách viết setState (Junior)
- Cách viết Provider (Senior)
- So sánh hiệu năng
- Best practices

👉 **Đọc để hiểu SÂU!**

---

## 🚀 Cách chạy project

### Bước 1: Kiểm tra Flutter SDK
```powershell
flutter doctor
```

### Bước 2: Cài dependencies
```powershell
cd d:\Fulutter_Mobile\my_todo_app
flutter pub get
```

### Bước 3: Chạy app
```powershell
# List devices
flutter devices

# Chạy trên device/emulator
flutter run

# Hoặc chọn device
flutter run -d <device_id>
```

### Bước 4: Hot reload
- Sửa code → nhấn `r` trong terminal để hot reload
- Sửa lớn → nhấn `R` để hot restart
- Thoát → nhấn `q`

---

## 🎯 2 phiên bản code trong project

### ✅ Phiên bản 1: setState (Code CŨ)
**File:** `lib/main.dart` - class `TodoScreen`

**Đặc điểm:**
- ❌ Tất cả code trong 1 file
- ❌ Logic + UI lẫn lộn
- ❌ setState rebuild toàn bộ widget tree
- ❌ Khó maintain

**Khi nào dùng:**
- App cực kỳ đơn giản (1-2 màn hình)
- Widget nhỏ, độc lập

---

### ✅ Phiên bản 2: Provider (Code MỚI - CHUẨN PRODUCTION)
**Files:** 
- `lib/main.dart` - class `MyApp`
- `lib/providers/todo_provider.dart`
- `lib/screens/todo_screen_refactored.dart`
- `lib/widgets/`

**Đặc điểm:**
- ✅ Tách riêng Model, Provider, Screen, Widget
- ✅ Logic tách khỏi UI
- ✅ Chỉ rebuild phần cần thiết
- ✅ Dễ maintain, dễ test

**Khi nào dùng:**
- App từ 3 màn hình trở lên
- Team nhiều người
- **Production app (app thật)**

---

## 📖 Quy trình học của em

### Tuần 1-2: Hiểu cơ bản
1. Đọc **LEARNING_GUIDE.md** từ đầu đến cuối
2. Chạy app, test thử các tính năng
3. Đọc code trong `main.dart` (cả 2 phiên bản)
4. So sánh 2 cách viết, hiểu khác biệt

### Tuần 3-4: Thực hành
1. Làm 5 bài tập trong **LEARNING_GUIDE.md**:
   - Filter (All/Active/Completed)
   - Dark mode
   - Search
   - Categories
   - Reminder

2. Code trong branch riêng:
```powershell
git checkout -b feature/your-name-filter
# Code...
git add .
git commit -m "feat: add filter functionality"
git push origin feature/your-name-filter
```

### Tháng 2: Dự án riêng
Tự build 1 app hoàn chỉnh:
- Weather app
- News app
- Chat app
- E-commerce app (khó nhất)

---

## 🎓 Kinh nghiệm từ Senior

### 1. **Code PHẢI clean**
```dart
// ❌ BAD
var x = getData();

// ✅ GOOD
final List<TodoItem> todos = await todoRepository.fetchTodos();
```

### 2. **Comment CHỈ khi cần thiết**
```dart
// ❌ BAD
// This function adds a todo
void addTodo() {}

// ✅ GOOD (code tự giải thích)
void addTodo() {}

// ✅ GOOD (comment giải thích "tại sao")
// Using debounce để tránh gọi API quá nhiều
Timer.periodic(Duration(milliseconds: 500), (_) => search());
```

### 3. **Naming convention**
```dart
// Classes: PascalCase
class TodoProvider {}

// Variables, functions: camelCase
final String userName = 'John';
void fetchData() {}

// Constants: UPPER_SNAKE_CASE
const int MAX_ITEMS = 100;

// Private: prefix _
final String _privateVariable = 'secret';
void _privateMethod() {}
```

### 4. **Error handling LUÔN LUÔN có**
```dart
// ❌ BAD
final data = await api.fetchData();

// ✅ GOOD
try {
  final data = await api.fetchData();
} on SocketException {
  showError('Lỗi mạng');
} catch (e) {
  showError('Lỗi không xác định');
}
```

### 5. **Test là BẮT BUỘC trong production**
```dart
// test/todo_provider_test.dart
void main() {
  test('Add todo should increase list length', () {
    final provider = TodoProvider();
    provider.addTodo('Test task');
    expect(provider.todos.length, 1);
  });
}
```

---

## 🔥 Câu hỏi thường gặp

### Q1: Tại sao có 2 phiên bản code trong main.dart?
**A:** Để em so sánh và học! Code cũ (setState) dễ hiểu hơn, code mới (Provider) chuẩn production hơn.

### Q2: Nên học phiên bản nào trước?
**A:** Học setState trước (đơn giản), hiểu rõi mới học Provider. Đừng bỏ qua setState!

### Q3: Khi nào dùng StatelessWidget vs StatefulWidget?
**A:** 
- StatelessWidget: UI không đổi (logo, text tĩnh)
- StatefulWidget: UI thay đổi (form, list, animation)
- **Rule: Dùng Stateless trước, chỉ chuyển Stateful khi cần setState**

### Q4: Provider hay BLoC?
**A:**
- **Provider:** App vừa/nhỏ (5-20 màn hình), dễ học
- **BLoC:** App lớn (>20 màn hình), team nhiều người
- **Em học Provider trước!**

### Q5: Hot reload vs Hot restart?
**A:**
- **Hot reload (r):** Giữ state, chỉ reload UI → nhanh
- **Hot restart (R):** Reset state, reload toàn app → chậm hơn
- **Dùng reload khi sửa UI, restart khi sửa logic**

### Q6: Tại sao có lỗi `Undefined name 'SharedPreferences'` ở code cũ?
**A:** Đó là code cũ, không được sử dụng nữa. App hiện chạy bằng **Provider version**, code cũ chỉ để em tham khảo. Nếu muốn chạy code cũ, đổi `home: const TodoScreenRefactored()` thành `home: const TodoScreen()` trong `MyApp`.

---

## 🎯 Mục tiêu của em

- [ ] **Tuần 1:** Hiểu code, chạy được app
- [ ] **Tuần 2:** Hiểu khác biệt setState vs Provider
- [ ] **Tuần 3:** Hoàn thành 2 bài tập đầu
- [ ] **Tuần 4:** Hoàn thành 5 bài tập
- [ ] **Tháng 2:** Build 1 app riêng hoàn chỉnh

---

## 📞 Khi gặp khó khăn

1. **Đọc lại tài liệu** (LEARNING_GUIDE.md, CHEAT_SHEET.md)
2. **Google:** "flutter how to..." hoặc "flutter error..."
3. **Flutter docs:** https://flutter.dev
4. **Ask anh!** (Nhưng phải thử tự giải quyết trước)

---

## 💪 Động lực

> "The expert in anything was once a beginner."
> 
> Mọi senior đều từng là junior. Điều quan trọng là **code mỗi ngày**!

**🚀 Chúc em thành công trên con đường trở thành Flutter Developer!**

---

**Made with ❤️ by Senior Hưng - Công ty Hưng**

---

## 📋 Checklist học Flutter

### Level 1: Junior (Hiện tại của em)
- [x] Cài Flutter SDK
- [x] Chạy được app đầu tiên
- [ ] Hiểu Widget tree
- [ ] Hiểu StatelessWidget vs StatefulWidget
- [ ] Hiểu setState()
- [ ] Biết sử dụng Container, Row, Column
- [ ] Biết sử dụng ListView
- [ ] Biết Navigation cơ bản

### Level 2: Mid (Mục tiêu 3 tháng)
- [ ] Hiểu Provider
- [ ] Biết xử lý Async/Await
- [ ] Biết call API
- [ ] Biết parse JSON
- [ ] Biết lưu data local (SharedPreferences)
- [ ] Biết tạo custom widget
- [ ] Biết basic animation

### Level 3: Senior (Mục tiêu 1 năm)
- [ ] Master state management (BLoC/Riverpod)
- [ ] Biết viết test
- [ ] Biết CI/CD
- [ ] Biết optimize performance
- [ ] Biết clean architecture
- [ ] Đã ship ít nhất 2 app lên Store

**Hãy check từng mục khi hoàn thành! 🎯**
