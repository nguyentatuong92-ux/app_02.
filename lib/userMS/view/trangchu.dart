// lib/view/trangchu.dart
import 'package:flutter/material.dart';
import '../db/database.dart';
import '../model/user.dart';
import 'package:app_02/userMS/view/danhsach.dart';
import 'user_form.dart';
import 'user_detail.dart';

class TrangChu extends StatefulWidget {
  const TrangChu({Key? key}) : super(key: key);

  @override
  State<TrangChu> createState() => _TrangChuState();
}

class _TrangChuState extends State<TrangChu> {
  bool _isShowingForm = false;
  User? _selectedUser;

  // Hàm tải lại danh sách
  void _refreshData() {
    setState(
      () {},
    ); // setState sẽ yêu cầu màn hình vẽ lại với dữ liệu mới từ Database
  }

  @override
  Widget build(BuildContext context) {
    List<User> userList = Database.getAllUsers();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Danh sách người dùng"),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _refreshData, // Tải lại dữ liệu
            tooltip: 'Tải lại',
          ),
        ],
      ),
      body: _isShowingForm
          ? UserForm(
              userToEdit: _selectedUser,
              onSave: (user) {
                if (_selectedUser == null) {
                  Database.addUser(user);
                } else {
                  Database.updateUser(user);
                }
                setState(() {
                  _isShowingForm = false;
                });
              },
              onCancel: () {
                setState(() {
                  _isShowingForm = false;
                });
              },
            )
          : ListView.builder(
              itemCount: userList.length,
              itemBuilder: (context, index) {
                final user = userList[index];
                // Đổi 'danhsach' thành 'DanhSach' (Viết hoa chữ D và chữ S)
                return DanhSach(
                  user: user,
                  // Bổ sung sự kiện chạm vào thẻ để mở trang chi tiết
                  onTapDetail: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => UserDetail(user: user),
                      ),
                    );
                  },
                  onEdit: () {
                    setState(() {
                      _selectedUser = user;
                      _isShowingForm = true;
                    });
                  },
                  onDelete: () {
                    setState(() {
                      Database.deleteUser(user.id);
                    });
                  },
                );
              },
            ),

      floatingActionButton: !_isShowingForm
          ? FloatingActionButton(
              onPressed: () {
                setState(() {
                  _selectedUser = null;
                  _isShowingForm = true;
                });
              },
              backgroundColor: const Color(0xFFE8DEFF),
              child: const Icon(Icons.add),
            )
          : null,
    );
  }
}
