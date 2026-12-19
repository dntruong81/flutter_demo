import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Color(0xFFF5F7FA), // Màu nền tổng thể nhẹ nhàng
        body: Center(
          child: ProfileCard(), // Gọi widget hồ sơ cá nhân ở đây
        ),
      ),
    );
  }
}

// 1. Cấu trúc mã nguồn StatelessWidget tùy biến của riêng sinh viên
class ProfileCard extends StatelessWidget {
  const ProfileCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      // 2. Widget Container làm khung bao ngoài lớn
      width: 340,
      height: 220,
      decoration: BoxDecoration(
        color: Colors.white, // Màu nền trắng thanh lịch
        // Bo tròn bốn góc bằng borderRadius
        borderRadius: BorderRadius.circular(24.0),
        // Thêm bóng đổ mờ mịn nghệ thuật bằng boxShadow
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 20.0,
            spreadRadius: 2.0,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      // 3. Kết hợp sử dụng Padding để căn chỉnh khoảng cách lề trong hợp lý
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Chèn hình ảnh đại diện cá nhân dạng tròn từ mạng internet bằng Image.network kết hợp BoxShape.circle
            Container(
              width: 90,
              height: 90,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                image: DecorationImage(
                  image: NetworkImage(
                    'https://picsum.photos/863', // Link ảnh mẫu từ internet (tự động thay đổi ngẫu nhiên)
                  ),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            // Khoảng cách đệm bằng SizedBox giữa ảnh và phần chữ
            const SizedBox(width: 20),

            // 4. Sử dụng Text tùy biến các định dạng TextStyle chi tiết
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Nguyễn Văn A', // Thay bằng tên của bạn
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1A1D1E),
                    ),
                  ),
                  // Khoảng cách đệm bằng SizedBox
                  const SizedBox(height: 6),
                  Text(
                    'Sinh viên CNTT',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: Colors.blue.shade700,
                    ),
                  ),
                  // Khoảng cách đệm bằng SizedBox
                  const SizedBox(height: 12),
                  const Text(
                    'Mã SV: 12345678\nLớp: KTPM-K20\nEmail: sv@school.edu.vn',
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey,
                      height: 1.4, // Độ giãn dòng cho ngay ngắn
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
