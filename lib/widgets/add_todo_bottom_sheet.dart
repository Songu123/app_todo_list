import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/todo_provider.dart';

/// Bottom sheet để thêm task mới
/// 💡 KINH NGHIỆM: Bottom sheet UX tốt hơn Dialog trên mobile
class AddTodoBottomSheet extends StatefulWidget {
  const AddTodoBottomSheet({super.key});

  @override
  State<AddTodoBottomSheet> createState() => _AddTodoBottomSheetState();
}

class _AddTodoBottomSheetState extends State<AddTodoBottomSheet> {
  final _controller = TextEditingController();
  final _formKey = GlobalKey<FormState>(); // Dùng để validate form

  @override
  void dispose() {
    _controller.dispose(); // QUAN TRỌNG: Hủy controller để tránh memory leak
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      // Padding cho bàn phím (khi bàn phím hiện, bottom sheet đẩy lên)
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
        left: 16,
        right: 16,
        top: 16,
      ),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min, // Chỉ chiếm chiều cao tối thiểu
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Header
            Row(
              children: [
                const Icon(Icons.add_task, color: Colors.blue),
                const SizedBox(width: 8),
                const Text(
                  'Thêm task mới',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Input field với validation
            TextFormField(
              controller: _controller,
              autofocus: true, // Tự động focus
              maxLength: 100, // Giới hạn ký tự
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Tiêu đề task',
                hintText: 'Ví dụ: Học Flutter Provider',
                prefixIcon: Icon(Icons.edit),
              ),
              // Validator: Kiểm tra input hợp lệ
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Vui lòng nhập tiêu đề';
                }
                if (value.trim().length < 3) {
                  return 'Tiêu đề phải có ít nhất 3 ký tự';
                }
                return null; // null = hợp lệ
              },
              // Enter để submit
              onFieldSubmitted: (_) => _submitTask(),
            ),
            const SizedBox(height: 16),

            // Button thêm
            ElevatedButton.icon(
              onPressed: _submitTask,
              icon: const Icon(Icons.check),
              label: const Text('Thêm task'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.all(16),
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  /// Submit task
  void _submitTask() {
    // Validate form trước
    if (_formKey.currentState!.validate()) {
      context.read<TodoProvider>().addTodo(_controller.text);
      Navigator.pop(context); // Đóng bottom sheet
      
      // Snackbar thông báo thành công
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('✅ Đã thêm task mới'),
          duration: Duration(seconds: 2),
          behavior: SnackBarBehavior.floating, // Floating snackbar đẹp hơn
        ),
      );
    }
  }
}
