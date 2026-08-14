import 'package:flutter/material.dart';

/// Bảng màu DUY NHẤT của toàn bộ app.
/// Mọi screen phải dùng các hằng số ở đây, KHÔNG tự khai báo màu riêng
/// để tránh lệch tông giữa các màn hình.
class AppColors {
  AppColors._();

  // Màu thương hiệu chính (đồng bộ theo ảnh thiết kế)
  static const Color primary = Color(0xFF1C7A6B);
  static const Color primaryDark = Color(0xFF14584D);
  static const Color primaryLight = Color(0xFFE8F2EF);

  // Nền & bề mặt
  static const Color background = Colors.white;
  static const Color surface = Color(0xFFF4F6F6);
  static const Color searchBg = Color(0xFFF1F3F4);
  static const Color groupHeaderBg = Color(0xFFF2F4F5);

  // Chữ
  static const Color textDark = Color(0xFF1E1E1E);
  static const Color textMuted = Color(0xFF8E8E93);

  // Trạng thái
  static const Color danger = Color(0xFFE53935);
  static const Color dangerBg = Color(0xFFFFF5F5);
  static const Color success = primary;

  // Bảng màu để gắn nhãn cho từng thẻ NFC (color picker khi tạo/sửa thẻ)
  static const List<Color> cardColorPalette = [
    Color(0xFF1C7A6B), // xanh ngọc (mặc định)
    Color(0xFF2F6FE0), // xanh dương
    Color(0xFFE08A2F), // cam
    Color(0xFF2FA84F), // xanh lá
    Color(0xFFD23D7A), // hồng
    Color(0xFF7A4FD2), // tím
  ];
}
