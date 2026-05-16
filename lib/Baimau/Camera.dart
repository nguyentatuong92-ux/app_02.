import 'dart:io'; // Dùng để làm việc với các tệp (File)
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';

class CameraScreen extends StatefulWidget {
  @override
  _CameraScreenState createState() => _CameraScreenState();
}

class _CameraScreenState extends State<CameraScreen> {
  // Biến này dùng để lưu trữ đường dẫn của bức ảnh sau khi chụp
  File? _imageFile;

  // Khởi tạo công cụ chụp ảnh
  final ImagePicker _picker = ImagePicker();

  /// Hàm xử lý logic chụp ảnh
  Future<void> _takePhoto() async {
    // 1. Kiểm tra và xin quyền Camera trước tiên
    PermissionStatus cameraStatus = await Permission.camera.request();

    if (cameraStatus.isGranted) {
      // 2. Nếu đã có quyền, tiến hành mở máy ảnh
      try {
        // Hàm pickImage sẽ mở máy ảnh và chờ người dùng chụp
        final XFile? pickedFile = await _picker.pickImage(
          source: ImageSource.camera, // Chỉ định nguồn là máy ảnh
          imageQuality:
              80, // Giảm chất lượng ảnh một chút để tối ưu dung lượng (0-100)
        );

        // 3. Kiểm tra xem người dùng có thực sự chụp ảnh không (hay họ bấm hủy)
        if (pickedFile != null) {
          setState(() {
            // Lưu tệp ảnh vào biến _imageFile để cập nhật giao diện
            _imageFile = File(pickedFile.path);
          });
          print("✅ Chụp ảnh thành công: ${pickedFile.path}");
        }
      } catch (e) {
        print("❌ Có lỗi xảy ra khi mở máy ảnh: $e");
      }
    } else {
      // Xử lý khi người dùng từ chối cấp quyền
      print("❌ Bạn cần cấp quyền máy ảnh để sử dụng tính năng này.");
      // Tùy chọn: Mở cài đặt để người dùng tự cấp quyền
      // openAppSettings();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ứng dụng Chụp Ảnh')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Khu vực hiển thị ảnh
            Container(
              width: 300,
              height: 400,
              decoration: BoxDecoration(
                color: Colors.grey[200],
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(10),
              ),
              // Nếu đã có ảnh (_imageFile khác null) thì hiển thị ảnh, nếu chưa thì hiện chữ
              child: _imageFile != null
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.file(
                        _imageFile!,
                        fit: BoxFit.cover, // Căn chỉnh ảnh cho vừa khung
                      ),
                    )
                  : const Center(
                      child: Text(
                        'Chưa có ảnh nào được chụp',
                        style: TextStyle(color: Colors.grey),
                      ),
                    ),
            ),
            const SizedBox(height: 30),

            // Nút bấm để gọi hàm _takePhoto
            ElevatedButton.icon(
              onPressed: _takePhoto,
              icon: const Icon(Icons.camera_alt),
              label: const Text('Mở Máy Ảnh'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 15,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
