# 🚀 FLUTTER CHEAT SHEET - SENIOR TIPS

## 📱 Widgets cơ bản

### Layout Widgets
```dart
// Container - "Hộp" vạn năng
Container(
  width: 100,
  height: 100,
  padding: EdgeInsets.all(16),
  margin: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
  decoration: BoxDecoration(
    color: Colors.blue,
    borderRadius: BorderRadius.circular(12),
    boxShadow: [
      BoxShadow(
        color: Colors.black26,
        blurRadius: 4,
        offset: Offset(0, 2),
      ),
    ],
  ),
  child: Text('Hello'),
)

// Row - Xếp ngang
Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween, // start, end, center, spaceAround
  crossAxisAlignment: CrossAxisAlignment.center,     // start, end, center, stretch
  children: [
    Icon(Icons.star),
    Text('Rating'),
    Text('4.5'),
  ],
)

// Column - Xếp dọc
Column(
  mainAxisAlignment: MainAxisAlignment.start,
  crossAxisAlignment: CrossAxisAlignment.stretch,
  children: [
    Text('Title'),
    Text('Subtitle'),
  ],
)

// Stack - Xếp chồng (như Photoshop layers)
Stack(
  children: [
    Image.network('url'),
    Positioned(
      top: 10,
      right: 10,
      child: Icon(Icons.favorite),
    ),
  ],
)

// Expanded - Chiếm hết không gian còn lại
Row(
  children: [
    Text('Fixed'),
    Expanded(child: TextField()),  // Chiếm hết width còn lại
    Icon(Icons.send),
  ],
)

// Flexible - Linh hoạt hơn Expanded
Row(
  children: [
    Flexible(
      flex: 2,  // Tỉ lệ 2:1
      child: Container(color: Colors.red),
    ),
    Flexible(
      flex: 1,
      child: Container(color: Colors.blue),
    ),
  ],
)
```

---

## 🎨 Input Widgets

```dart
// TextField - Ô nhập liệu
TextField(
  controller: _controller,
  decoration: InputDecoration(
    labelText: 'Email',
    hintText: 'name@example.com',
    prefixIcon: Icon(Icons.email),
    suffixIcon: Icon(Icons.clear),
    border: OutlineInputBorder(),
    errorText: _error,  // Hiển thị lỗi
  ),
  keyboardType: TextInputType.emailAddress,
  obscureText: true,  // Ẩn text (password)
  maxLength: 50,
  onChanged: (value) {
    // Gọi mỗi khi user gõ
  },
  onSubmitted: (value) {
    // Gọi khi user nhấn Enter
  },
)

// Checkbox
Checkbox(
  value: _isChecked,
  onChanged: (bool? value) {
    setState(() {
      _isChecked = value ?? false;
    });
  },
)

// Switch
Switch(
  value: _isSwitched,
  onChanged: (value) {
    setState(() {
      _isSwitched = value;
    });
  },
)

// DropdownButton
DropdownButton<String>(
  value: _selectedValue,
  items: ['Option 1', 'Option 2', 'Option 3']
      .map((item) => DropdownMenuItem(
            value: item,
            child: Text(item),
          ))
      .toList(),
  onChanged: (value) {
    setState(() {
      _selectedValue = value!;
    });
  },
)
```

---

## 📋 List Widgets

```dart
// ListView - List đơn giản
ListView(
  children: [
    ListTile(title: Text('Item 1')),
    ListTile(title: Text('Item 2')),
  ],
)

// ListView.builder - List động (KHUYÊN DÙNG)
ListView.builder(
  itemCount: items.length,
  itemBuilder: (context, index) {
    return ListTile(
      title: Text(items[index]),
    );
  },
)

// GridView - Lưới
GridView.builder(
  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
    crossAxisCount: 2,      // 2 cột
    crossAxisSpacing: 10,   // Khoảng cách ngang
    mainAxisSpacing: 10,    // Khoảng cách dọc
    childAspectRatio: 1,    // Tỉ lệ width/height
  ),
  itemCount: items.length,
  itemBuilder: (context, index) {
    return Card(child: Text(items[index]));
  },
)

// ListTile - Item list chuẩn
ListTile(
  leading: CircleAvatar(child: Icon(Icons.person)),
  title: Text('John Doe'),
  subtitle: Text('Software Engineer'),
  trailing: Icon(Icons.arrow_forward),
  onTap: () {
    // Handle tap
  },
)
```

---

## 🎭 Buttons

```dart
// ElevatedButton - Nút nổi (primary action)
ElevatedButton(
  onPressed: () {},
  style: ElevatedButton.styleFrom(
    backgroundColor: Colors.blue,
    foregroundColor: Colors.white,
    padding: EdgeInsets.symmetric(horizontal: 32, vertical: 16),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(8),
    ),
  ),
  child: Text('Submit'),
)

// TextButton - Nút text (secondary action)
TextButton(
  onPressed: () {},
  child: Text('Cancel'),
)

// OutlinedButton - Nút viền
OutlinedButton(
  onPressed: () {},
  child: Text('Learn More'),
)

// IconButton - Nút icon
IconButton(
  icon: Icon(Icons.delete),
  color: Colors.red,
  onPressed: () {},
)

// FloatingActionButton - Nút tròn nổi
FloatingActionButton(
  onPressed: () {},
  child: Icon(Icons.add),
)

// FloatingActionButton.extended - FAB có text
FloatingActionButton.extended(
  onPressed: () {},
  icon: Icon(Icons.add),
  label: Text('Add Item'),
)
```

---

## 🚦 Navigation

```dart
// Push - Chuyển màn hình
Navigator.push(
  context,
  MaterialPageRoute(
    builder: (context) => SecondScreen(),
  ),
);

// Pop - Quay lại
Navigator.pop(context);

// Pop với data
Navigator.pop(context, 'result data');

// Push với data
Navigator.push(
  context,
  MaterialPageRoute(
    builder: (context) => DetailScreen(item: item),
  ),
);

// Named routes (KHUYÊN DÙNG cho app lớn)
// main.dart
MaterialApp(
  routes: {
    '/': (context) => HomeScreen(),
    '/detail': (context) => DetailScreen(),
    '/settings': (context) => SettingsScreen(),
  },
)

// Navigate
Navigator.pushNamed(context, '/detail');

// Replace - Thay thế màn hình hiện tại
Navigator.pushReplacementNamed(context, '/home');

// Pop until - Về màn hình đầu
Navigator.popUntil(context, (route) => route.isFirst);
```

---

## 🎁 Dialogs & BottomSheets

```dart
// AlertDialog
showDialog(
  context: context,
  builder: (context) => AlertDialog(
    title: Text('Confirm'),
    content: Text('Are you sure?'),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),
        child: Text('Cancel'),
      ),
      ElevatedButton(
        onPressed: () {
          // Handle confirm
          Navigator.pop(context);
        },
        child: Text('OK'),
      ),
    ],
  ),
);

// Bottom Sheet
showModalBottomSheet(
  context: context,
  isScrollControlled: true,  // Cho phép chiều cao tùy chỉnh
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
  ),
  builder: (context) => Padding(
    padding: EdgeInsets.only(
      bottom: MediaQuery.of(context).viewInsets.bottom, // Đẩy lên khi keyboard hiện
    ),
    child: Container(
      padding: EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('Bottom Sheet'),
          TextField(),
        ],
      ),
    ),
  ),
);

// SnackBar - Thông báo nhỏ ở bottom
ScaffoldMessenger.of(context).showSnackBar(
  SnackBar(
    content: Text('Saved successfully'),
    duration: Duration(seconds: 2),
    action: SnackBarAction(
      label: 'Undo',
      onPressed: () {},
    ),
  ),
);
```

---

## 📞 Async/Await

```dart
// Future - Tương lai nhận được data
Future<String> fetchData() async {
  await Future.delayed(Duration(seconds: 2));
  return 'Data loaded';
}

// Gọi async function
void loadData() async {
  try {
    final data = await fetchData();
    print(data);
  } catch (e) {
    print('Error: $e');
  }
}

// FutureBuilder - Widget tự rebuild khi Future complete
FutureBuilder<String>(
  future: fetchData(),
  builder: (context, snapshot) {
    if (snapshot.connectionState == ConnectionState.waiting) {
      return CircularProgressIndicator();
    }
    
    if (snapshot.hasError) {
      return Text('Error: ${snapshot.error}');
    }
    
    if (snapshot.hasData) {
      return Text('Data: ${snapshot.data}');
    }
    
    return Text('No data');
  },
)

// StreamBuilder - Widget tự rebuild khi Stream emit data
StreamBuilder<int>(
  stream: Stream.periodic(Duration(seconds: 1), (i) => i),
  builder: (context, snapshot) {
    if (snapshot.hasData) {
      return Text('Count: ${snapshot.data}');
    }
    return Text('Waiting...');
  },
)
```

---

## 🎨 Theming

```dart
// Định nghĩa theme
ThemeData(
  primaryColor: Colors.blue,
  brightness: Brightness.light,
  
  // AppBar theme
  appBarTheme: AppBarTheme(
    backgroundColor: Colors.blue,
    foregroundColor: Colors.white,
    elevation: 0,
  ),
  
  // Button theme
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: Colors.blue,
      foregroundColor: Colors.white,
      padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
    ),
  ),
  
  // Text theme
  textTheme: TextTheme(
    headlineLarge: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
    bodyLarge: TextStyle(fontSize: 16),
  ),
  
  // Input theme
  inputDecorationTheme: InputDecorationTheme(
    border: OutlineInputBorder(),
    filled: true,
    fillColor: Colors.grey[100],
  ),
)

// Sử dụng theme
Text(
  'Title',
  style: Theme.of(context).textTheme.headlineLarge,
)

ElevatedButton(
  onPressed: () {},
  style: Theme.of(context).elevatedButtonTheme.style,
  child: Text('Button'),
)
```

---

## 🔧 Useful Extensions

```dart
// Tạo file: lib/utils/extensions.dart

// String extensions
extension StringExtension on String {
  String capitalize() {
    if (isEmpty) return this;
    return '${this[0].toUpperCase()}${substring(1)}';
  }
  
  bool get isValidEmail {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(this);
  }
}

// DateTime extensions
extension DateTimeExtension on DateTime {
  String get formattedDate {
    return '$day/$month/$year';
  }
  
  bool get isToday {
    final now = DateTime.now();
    return year == now.year && month == now.month && day == now.day;
  }
}

// BuildContext extensions
extension ContextExtension on BuildContext {
  // Navigate shortcuts
  void pushScreen(Widget screen) {
    Navigator.push(this, MaterialPageRoute(builder: (_) => screen));
  }
  
  void pop() {
    Navigator.pop(this);
  }
  
  // Theme shortcuts
  ThemeData get theme => Theme.of(this);
  TextTheme get textTheme => Theme.of(this).textTheme;
  ColorScheme get colors => Theme.of(this).colorScheme;
  
  // MediaQuery shortcuts
  double get width => MediaQuery.of(this).size.width;
  double get height => MediaQuery.of(this).size.height;
  
  // Show snackbar
  void showSnackBar(String message) {
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }
}

// Sử dụng:
'hello'.capitalize() // 'Hello'
'test@email.com'.isValidEmail // true
DateTime.now().formattedDate // '18/11/2025'
context.pushScreen(DetailScreen())
context.showSnackBar('Success')
```

---

## 🚀 Performance Tips

```dart
// 1. Dùng const constructor
// ❌ BAD
Text('Hello')

// ✅ GOOD
const Text('Hello')

// 2. Tách widget nhỏ
// ❌ BAD
ListView.builder(
  itemBuilder: (context, index) {
    return Card(
      child: Column(
        children: [
          // 50 dòng code...
        ],
      ),
    );
  },
)

// ✅ GOOD
ListView.builder(
  itemBuilder: (context, index) {
    return MyListItem(item: items[index]);
  },
)

// 3. Dùng key cho list items động
ListView.builder(
  itemBuilder: (context, index) {
    return MyListItem(
      key: ValueKey(items[index].id),  // ✅ QUAN TRỌNG
      item: items[index],
    );
  },
)

// 4. Cache images
CachedNetworkImage(
  imageUrl: 'url',
  placeholder: (context, url) => CircularProgressIndicator(),
  errorWidget: (context, url, error) => Icon(Icons.error),
)

// 5. Lazy loading cho list lớn
ListView.builder(
  itemCount: 1000000,  // 1 triệu items vẫn OK!
  itemBuilder: (context, index) {
    return ListTile(title: Text('Item $index'));
  },
)
```

---

## 🐛 Debugging

```dart
// Print
debugPrint('Value: $value');  // ✅ Dùng debugPrint thay vì print

// Assert
assert(value >= 0, 'Value must be positive');

// Try-catch
try {
  final result = await api.fetchData();
} on SocketException catch (e) {
  print('Network error: $e');
} on HttpException catch (e) {
  print('HTTP error: $e');
} catch (e, stackTrace) {
  print('Error: $e');
  print('Stack trace: $stackTrace');
}

// Flutter Inspector (trong DevTools)
// - View widget tree
// - Measure performance
// - Find memory leaks
```

---

## 📦 Essential Packages

```yaml
dependencies:
  # State Management
  provider: ^6.0.0
  riverpod: ^2.0.0
  bloc: ^8.0.0
  
  # Network
  dio: ^5.0.0              # HTTP client mạnh hơn http
  http: ^1.0.0
  
  # Storage
  shared_preferences: ^2.0.0
  hive: ^2.0.0             # NoSQL DB nhanh
  sqflite: ^2.0.0          # SQLite DB
  
  # UI
  cached_network_image: ^3.0.0
  flutter_svg: ^2.0.0
  shimmer: ^3.0.0          # Loading effect
  
  # Utils
  intl: ^0.18.0            # Date/number formatting
  uuid: ^4.0.0
  path_provider: ^2.0.0    # Get app directories
  
  # Firebase
  firebase_core: ^2.0.0
  firebase_auth: ^4.0.0
  cloud_firestore: ^4.0.0
  
  # Local Notifications
  flutter_local_notifications: ^15.0.0
```

---

## 💡 Pro Tips

1. **Luôn dispose controllers**
```dart
@override
void dispose() {
  _controller.dispose();
  super.dispose();
}
```

2. **Dùng MediaQuery cho responsive**
```dart
final width = MediaQuery.of(context).size.width;
if (width > 600) {
  // Tablet layout
} else {
  // Mobile layout
}
```

3. **Form validation**
```dart
final _formKey = GlobalKey<FormState>();

if (_formKey.currentState!.validate()) {
  // Form is valid
}
```

4. **SafeArea cho notch/status bar**
```dart
SafeArea(
  child: Scaffold(...),
)
```

5. **Keyboard dismiss**
```dart
GestureDetector(
  onTap: () => FocusScope.of(context).unfocus(),
  child: Scaffold(...),
)
```

---

**🎓 Học mỗi ngày, em sẽ thành senior!**
