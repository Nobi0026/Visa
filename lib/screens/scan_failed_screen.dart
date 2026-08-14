import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class ScanFailedScreen extends StatelessWidget {
  const ScanFailedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: AppColors.textDark, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Quét thất bại'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          child: Column(
            children: [
              const SizedBox(height: 20),
              Container(
                width: 72,
                height: 72,
                decoration: const BoxDecoration(color: AppColors.danger, shape: BoxShape.circle),
                child: const Icon(Icons.close, color: Colors.white, size: 44),
              ),
              const SizedBox(height: 20),
              const Text('Quét không thành công!',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.textDark)),
              const SizedBox(height: 8),
              const Text(
                'Không nhận diện được thẻ NFC.\nVui lòng kiểm tra lại vị trí đặt thẻ và thử lại.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 13, color: AppColors.textMuted, height: 1.4),
              ),
              const SizedBox(height: 28),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.dangerBg,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.danger.withValues(alpha: 0.2), width: 1),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Nguyên nhân có thể:',
                        style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: AppColors.danger)),
                    SizedBox(height: 8),
                    Text('• Thẻ đặt quá xa cảm biến NFC của thiết bị.', style: TextStyle(fontSize: 12, color: AppColors.textDark)),
                    SizedBox(height: 4),
                    Text('• Thẻ NFC không đúng định dạng hoặc đã bị hỏng.', style: TextStyle(fontSize: 12, color: AppColors.textDark)),
                    SizedBox(height: 4),
                    Text('• Thiết bị bị vướng ốp lưng quá dày.', style: TextStyle(fontSize: 12, color: AppColors.textDark)),
                  ],
                ),
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.pushReplacementNamed(context, '/scan_nfc'),
                  child: const Text('Thử quét lại'),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () => Navigator.pushReplacementNamed(context, '/main'),
                  child: const Text('Về trang chủ'),
                ),
              ),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }
}
