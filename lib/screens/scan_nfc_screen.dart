import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class ScanNFCScreen extends StatelessWidget {
  const ScanNFCScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: AppColors.textDark, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Quét thẻ NFC'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(flex: 2),
              GestureDetector(
                onTap: () => Navigator.pushReplacementNamed(context, '/scan_success'),
                child: Container(
                  width: 200,
                  height: 200,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.primaryLight,
                    border: Border.all(color: AppColors.primary.withValues(alpha: 0.3), width: 1.5),
                  ),
                  child: Center(
                    child: Container(
                      width: 90,
                      height: 90,
                      decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(20)),
                      child: const Icon(Icons.nfc, color: Colors.white, size: 52),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 36),
              const Text('Đưa thẻ NFC lại gần điện thoại',
                  style: TextStyle(fontSize: 14, color: AppColors.textMuted)),
              const SizedBox(height: 8),
              const Text('Đang chờ quét...',
                  style: TextStyle(fontSize: 14, color: AppColors.textDark, fontWeight: FontWeight.w500)),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(width: 8, height: 8, decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle)),
                  const SizedBox(width: 6),
                  Container(width: 8, height: 8, decoration: BoxDecoration(color: AppColors.primary.withValues(alpha: 0.3), shape: BoxShape.circle)),
                  const SizedBox(width: 6),
                  Container(width: 8, height: 8, decoration: BoxDecoration(color: AppColors.primary.withValues(alpha: 0.3), shape: BoxShape.circle)),
                ],
              ),
              const Spacer(flex: 2),

              // TODO: chưa tích hợp NFC thật (nfc_manager / flutter_nfc_kit).
              // 2 nút bên dưới chỉ để demo luồng UI — cần gỡ bỏ trước khi release.
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextButton.icon(
                    onPressed: () => Navigator.pushReplacementNamed(context, '/scan_success'),
                    icon: const Icon(Icons.check_circle, color: AppColors.primary, size: 18),
                    label: const Text('Simulate Success', style: TextStyle(color: AppColors.primary, fontSize: 12)),
                  ),
                  const SizedBox(width: 12),
                  TextButton.icon(
                    onPressed: () => Navigator.pushReplacementNamed(context, '/scan_failed'),
                    icon: const Icon(Icons.cancel, color: AppColors.danger, size: 18),
                    label: const Text('Simulate Failed', style: TextStyle(color: AppColors.danger, fontSize: 12)),
                  ),
                ],
              ),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }
}
