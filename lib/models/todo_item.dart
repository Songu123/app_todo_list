/// Model class - Đại diện cho 1 task trong app
/// Trong dự án thực tế, LUÔN tạo model riêng thay vì dùng String/Map
class TodoItem {
  final String id; // ID unique (dùng để xóa, sửa)
  String title; // Tiêu đề task
  bool isCompleted; // Đã hoàn thành chưa
  DateTime createdAt; // Thời gian tạo

  TodoItem({
    required this.id,
    required this.title,
    this.isCompleted = false,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  /// Convert sang Map để lưu vào SharedPreferences/Database
  /// Key insight: JSON trong Dart = Map<String, dynamic>
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'isCompleted': isCompleted,
      'createdAt': createdAt.toIso8601String(), // DateTime → String
    };
  }

  /// Tạo object từ Map (đọc từ storage)
  factory TodoItem.fromJson(Map<String, dynamic> json) {
    return TodoItem(
      id: json['id'] as String,
      title: json['title'] as String,
      isCompleted: json['isCompleted'] as bool,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }

  /// Copy object với một số field thay đổi
  /// Dùng khi update task mà không muốn thay đổi object gốc
  TodoItem copyWith({
    String? title,
    bool? isCompleted,
  }) {
    return TodoItem(
      id: id,
      title: title ?? this.title,
      isCompleted: isCompleted ?? this.isCompleted,
      createdAt: createdAt,
    );
  }
}
