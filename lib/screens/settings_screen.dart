import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notificationEnabled = true;
  bool _darkModeEnabled = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: AppColors.textDark, size: 20),
          onPressed: () {
            if (Navigator.canPop(context)) Navigator.pop(context);
          },
        ),
        title: const Text('Cài đặt'),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 28,
                backgroundColor: AppColors.primaryLight,
                child: const Text('N', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.primary)),
              ),
              const SizedBox(width: 16),
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Nguyễn Văn A', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textDark)),
                  SizedBox(height: 4),
                  Text('nguyenvana@gmail.com', style: TextStyle(fontSize: 13, color: AppColors.textMuted)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 24),
          _buildGroupHeader('Chung'),
          const SizedBox(height: 8),
          _buildSettingItem(
            title: 'Ngôn ngữ',
            onTap: () => _showDialog('Ngôn ngữ', 'Ứng dụng đang hỗ trợ mặc định Tiếng Việt.'),
          ),
          _buildSwitchItem(
            title: 'Thông báo',
            value: _notificationEnabled,
            onChanged: (val) => setState(() => _notificationEnabled = val),
          ),
          _buildSwitchItem(
            title: 'Chế độ tối',
            value: _darkModeEnabled,
            onChanged: (val) => setState(() => _darkModeEnabled = val),
          ),
          _buildSettingItem(
            title: 'Âm thanh quét',
            onTap: () => _showDialog('Âm thanh quét', 'Âm thanh sẽ phát mỗi khi quét thành công.'),
          ),
          const SizedBox(height: 20),
          _buildGroupHeader('Bảo mật'),
          const SizedBox(height: 8),
          _buildSettingItem(
            title: 'Đổi mật khẩu',
            onTap: () => _showDialog('Đổi mật khẩu', 'Vui lòng kiểm tra hộp thư email để nhận đường dẫn đặt lại mật khẩu.'),
          ),
          _buildSettingItem(
            title: 'Xác thực vân tay / Khuôn mặt',
            onTap: () => _showDialog('Sinh trắc học', 'Tính năng xác thực vân tay / FaceID đã được kích hoạt.'),
          ),
          const SizedBox(height: 24),
          InkWell(
            onTap: _showLogoutConfirm,
            borderRadius: BorderRadius.circular(12),
            child: const Padding(
              padding: EdgeInsets.symmetric(vertical: 14, horizontal: 16),
              child: Row(
                children: [
                  Icon(Icons.logout, color: AppColors.danger, size: 20),
                  SizedBox(width: 12),
                  Text('Đăng xuất', style: TextStyle(color: AppColors.danger, fontSize: 15, fontWeight: FontWeight.w600)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGroupHeader(String title) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(color: AppColors.groupHeaderBg, borderRadius: BorderRadius.circular(12)),
      child: Text(title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: AppColors.textDark)),
    );
  }

  Widget _buildSettingItem({required String title, required VoidCallback onTap}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 6),
      decoration: BoxDecoration(color: AppColors.groupHeaderBg, borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
        title: Text(title, style: const TextStyle(fontSize: 14, color: AppColors.textDark, fontWeight: FontWeight.w400)),
        trailing: const Icon(Icons.chevron_right, color: AppColors.textMuted, size: 20),
        onTap: onTap,
      ),
    );
  }

  Widget _buildSwitchItem({required String title, required bool value, required ValueChanged<bool> onChanged}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 6),
      decoration: BoxDecoration(color: AppColors.groupHeaderBg, borderRadius: BorderRadius.circular(12)),
      child: SwitchListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
        title: Text(title, style: const TextStyle(fontSize: 14, color: AppColors.textDark, fontWeight: FontWeight.w400)),
        value: value,
        activeThumbColor: AppColors.primary,
        onChanged: onChanged,
      ),
    );
  }

  void _showDialog(String title, String message) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        content: Text(message, style: const TextStyle(fontSize: 14)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(dialogContext), child: const Text('Đóng', style: TextStyle(color: AppColors.primary))),
        ],
      ),
    );
  }

  void _showLogoutConfirm() {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Đăng xuất'),
        content: const Text('Bạn có chắc chắn muốn đăng xuất khỏi tài khoản không?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(dialogContext), child: const Text('Hủy')),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.danger),
            onPressed: () {
              Navigator.pop(dialogContext);
              // Xóa toàn bộ ngăn xếp điều hướng, quay về Splash để đăng nhập lại.
              Navigator.of(context).pushNamedAndRemoveUntil('/splash', (route) => false);
            },
            child: const Text('Đăng xuất', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}
