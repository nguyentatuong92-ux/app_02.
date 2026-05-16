import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Học CRUD API',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const PostScreen(), // Gọi màn hình chính
    );
  }
}

// --- 1. MODEL (Mô hình) ---
class Post {
  final int id;
  final String title;
  final String body;

  Post({required this.id, required this.title, required this.body});

  factory Post.fromJson(Map<String, dynamic> json) {
    return Post(id: json['id'], title: json['title'], body: json['body']);
  }
}

// --- 2. GIAO DIỆN & LOGIC (UI & Logic) ---
class PostScreen extends StatefulWidget {
  const PostScreen({Key? key}) : super(key: key);

  @override
  State<PostScreen> createState() => _PostScreenState();
}

class _PostScreenState extends State<PostScreen> {
  // Biến chứa danh sách bài viết
  List<Post> _posts = [];
  // Biến kiểm tra xem ứng dụng có đang tải dữ liệu hay không
  bool _isLoading = true;

  final String baseUrl = 'https://jsonplaceholder.typicode.com/posts';

  @override
  void initState() {
    super.initState();
    // Ngay khi mở màn hình, tự động gọi hàm lấy dữ liệu
    _fetchPosts();
  }

  // --- CÁC HÀM CRUD ---

  // [READ] - Lấy dữ liệu
  Future<void> _fetchPosts() async {
    setState(() => _isLoading = true); // Hiển thị vòng xoay tải
    try {
      final response = await http.get(Uri.parse(baseUrl));
      if (response.statusCode == 200) {
        List<dynamic> data = json.decode(response.body);
        setState(() {
          // Lấy 10 bài viết đầu tiên cho đỡ dài
          _posts = data.map((json) => Post.fromJson(json)).take(10).toList();
          _isLoading = false; // Tắt vòng xoay
        });
      }
    } catch (e) {
      print("Lỗi: $e");
      setState(() => _isLoading = false);
    }
  }

  // [CREATE] - Thêm bài mới (Giả lập)
  Future<void> _createPost() async {
    try {
      final response = await http.post(
        Uri.parse(baseUrl),
        body: json.encode({
          'title': 'Bài viết mới của tôi',
          'body': 'Nội dung test',
          'userId': 1,
        }),
        headers: {'Content-Type': 'application/json; charset=UTF-8'},
      );
      if (response.statusCode == 201) {
        _showSnackBar('Đã tạo thành công (Chỉ là giả lập trên server)!');
      }
    } catch (e) {
      print(e);
    }
  }

  // [DELETE] - Xóa bài viết
  Future<void> _deletePost(int id) async {
    try {
      final response = await http.delete(Uri.parse('$baseUrl/$id'));
      if (response.statusCode == 200) {
        // Nếu API xóa thành công, ta xóa bài đó khỏi giao diện hiện tại
        setState(() {
          _posts.removeWhere((post) => post.id == id);
        });
        _showSnackBar('Đã xóa bài viết số $id');
      }
    } catch (e) {
      print(e);
    }
  }

  // Hàm hiển thị thông báo nhỏ ở dưới màn hình
  void _showSnackBar(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  // --- HÀM VẼ GIAO DIỆN ---
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Danh sách Post (CRUD)'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _fetchPosts, // Nút tải lại dữ liệu
          ),
        ],
      ),
      // Nút hình dấu + để Thêm bài viết
      floatingActionButton: FloatingActionButton(
        onPressed: _createPost,
        child: const Icon(Icons.add),
      ),
      // Nếu đang tải thì hiện vòng xoay, tải xong thì hiện danh sách
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: _posts.length,
              itemBuilder: (context, index) {
                final post = _posts[index];
                return Card(
                  margin: const EdgeInsets.all(8.0),
                  child: ListTile(
                    title: Text(
                      post.title,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(post.body),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () =>
                          _deletePost(post.id), // Bấm nút thùng rác để xóa
                    ),
                  ),
                );
              },
            ),
    );
  }
}
