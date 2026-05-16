// lib/view/user_form.dart
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../model/user.dart';
import 'package:intl/intl.dart';

class UserForm extends StatefulWidget {
  final User? userToEdit;
  final Function(User) onSave;
  final VoidCallback onCancel;

  const UserForm({
    Key? key,
    this.userToEdit,
    required this.onSave,
    required this.onCancel,
  }) : super(key: key);

  @override
  State<UserForm> createState() => _UserFormState();
}

class _UserFormState extends State<UserForm> {
  // BƯỚC 1: Tạo một khóa toàn cục (GlobalKey) để quản lý trạng thái của Form
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _nameCtrl = TextEditingController();
  final TextEditingController _emailCtrl = TextEditingController();
  final TextEditingController _phoneCtrl = TextEditingController();
  final TextEditingController _dobCtrl = TextEditingController();

  String _currentImagePath = '';
  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    if (widget.userToEdit != null) {
      _nameCtrl.text = widget.userToEdit!.name;
      _emailCtrl.text = widget.userToEdit!.email;
      _phoneCtrl.text = widget.userToEdit!.phone;
      _dobCtrl.text = widget.userToEdit!.dob;
      _currentImagePath = widget.userToEdit!.imagePath;
    }
  }

  void _showImageSourceActionSheet() {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return SafeArea(
          child: Wrap(
            children: [
              ListTile(
                leading: const Icon(Icons.photo_library),
                title: const Text('Chọn từ thư viện'),
                onTap: () {
                  _pickImage(ImageSource.gallery);
                  Navigator.of(context).pop();
                },
              ),
              ListTile(
                leading: const Icon(Icons.camera_alt),
                title: const Text('Chụp ảnh mới'),
                onTap: () {
                  _pickImage(ImageSource.camera);
                  Navigator.of(context).pop();
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      setState(() {
        _dobCtrl.text = DateFormat('dd/MM/yyyy').format(picked);
      });
      // BƯỚC 2: Yêu cầu Form kiểm tra lại lỗi của ô này sau khi đã chọn ngày
      _formKey.currentState?.validate();
    }
  }

  Future<void> _pickImage(ImageSource source) async {
    final XFile? pickedFile = await _picker.pickImage(source: source);
    if (pickedFile != null) {
      setState(() {
        _currentImagePath = pickedFile.path;
      });
    }
  }

  void _handleSave() {
    // BƯỚC 3: Gọi hàm kiểm tra toàn bộ Form
    // Hàm này sẽ chạy qua tất cả các thuộc tính 'validator' bên dưới.
    if (_formKey.currentState!.validate()) {
      // Nếu tất cả đều trả về null (nghĩa là không có lỗi), ta mới tiến hành lưu
      final savedUser = User(
        id: widget.userToEdit?.id ?? '',
        name: _nameCtrl.text.trim(),
        email: _emailCtrl.text.trim(),
        phone: _phoneCtrl.text.trim(),
        dob: _dobCtrl.text.trim(),
        imagePath: _currentImagePath,
      );

      widget.onSave(savedUser);
    } else {
      // Tùy chọn: Hiển thị thêm thông báo nếu người dùng chưa điền đúng
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Vui lòng kiểm tra và sửa các lỗi trên biểu mẫu.'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      // BƯỚC 4: Bọc toàn bộ nội dung nhập liệu vào trong widget Form
      child: Form(
        key: _formKey, // Truyền khóa vào Form
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              widget.userToEdit == null
                  ? "Thêm người dùng mới"
                  : "Cập nhật thông tin",
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            GestureDetector(
              onTap: _showImageSourceActionSheet,
              child: CircleAvatar(
                radius: 50,
                backgroundColor: Colors.grey[300],
                backgroundImage: _currentImagePath.isNotEmpty
                    ? FileImage(File(_currentImagePath))
                    : null,
                child: _currentImagePath.isEmpty
                    ? const Icon(
                        Icons.camera_alt,
                        size: 40,
                        color: Colors.white,
                      )
                    : null,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              "Chạm để chọn ảnh",
              style: TextStyle(color: Colors.grey, fontSize: 12),
            ),
            const SizedBox(height: 24),

            // BƯỚC 5: Đổi TextField thành TextFormField và thêm validator
            TextFormField(
              controller: _nameCtrl,
              decoration: InputDecoration(
                labelText: "Tên người dùng",
                prefixIcon: const Icon(Icons.person),
                suffixIcon: IconButton(
                  onPressed: () => _nameCtrl.clear(),
                  icon: const Icon(Icons.clear),
                ),
                border: const OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Tên người dùng không được để trống';
                }
                return null;
              },
            ),
            const SizedBox(height: 16), // Tăng khoảng cách một chút cho thoáng

            TextFormField(
              controller: _emailCtrl,
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(
                labelText: "Email",
                hintText: 'example@gmail.com',
                prefixIcon: const Icon(Icons.email_outlined),
                suffixIcon: IconButton(
                  onPressed: () => _emailCtrl.clear(),
                  icon: const Icon(Icons.clear_outlined),
                ),
                border: const OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Email không được để trống';
                }
                // Regex kiểm tra định dạng email tiêu chuẩn
                final emailRegex = RegExp(
                  r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
                );
                if (!emailRegex.hasMatch(value)) {
                  return 'Email không đúng định dạng';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            TextFormField(
              controller: _phoneCtrl,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                labelText: "Số điện thoại",
                prefixIcon: const Icon(Icons.contact_page_outlined),
                suffixIcon: IconButton(
                  onPressed: () => _phoneCtrl.clear(),
                  icon: const Icon(Icons.clear_outlined),
                ),
                border: const OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Số điện thoại không được để trống';
                }
                // Regex kiểm tra SĐT Việt Nam: Bắt đầu bằng 0 hoặc +84, tiếp theo là 3,5,7,8,9 và 8 chữ số.
                final phoneRegex = RegExp(r"^(0|\+84)[3|5|7|8|9][0-9]{8}$");
                if (!phoneRegex.hasMatch(value.trim())) {
                  return 'Số điện thoại Việt Nam không hợp lệ';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            TextFormField(
              controller: _dobCtrl,
              readOnly: true,
              onTap: () => _selectDate(context),
              decoration: const InputDecoration(
                labelText: "Ngày sinh",
                border: OutlineInputBorder(),
                suffixIcon: Icon(Icons.calendar_today),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Ngày sinh không được để trống';
                }
                return null;
              },
            ),
            const SizedBox(height: 24),

            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: widget.onCancel,
                  child: const Text("Hủy"),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: _handleSave,
                  child: const Text("Lưu"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
