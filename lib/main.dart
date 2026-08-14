import 'package:flutter/material.dart';

import 'theme/app_theme.dart';
import 'screens/splash_screen.dart';
import 'screens/auth_screens.dart';
import 'screens/main_tab_wrapper.dart';
import 'screens/card_screens.dart';
import 'screens/edit_card_screen.dart';
import 'screens/search_screen.dart';
import 'screens/scan_nfc_screen.dart';
import 'screens/scan_success_screen.dart';
import 'screens/scan_failed_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'NFC Card App',
      theme: AppTheme.light,

      // Splash là điểm vào đầu tiên, từ đó điều hướng tới Login hoặc Main.
      initialRoute: '/splash',

      routes: {
        '/splash': (context) => const SplashScreen(),
        '/login': (context) => const LoginScreen(),
        '/register': (context) => const RegisterScreen(),
        '/forgot_password': (context) => const ForgotPasswordScreen(),

        '/main': (context) => const MainTabWrapper(),
        '/search': (context) => const SearchScreen(),

        '/scan_nfc': (context) => const ScanNFCScreen(),
        '/scan_success': (context) => const ScanSuccessScreen(),
        '/scan_failed': (context) => const ScanFailedScreen(),

        '/card_detail': (context) => const CardDetailScreen(),
        '/edit_card': (context) => const EditCardScreen(),
      },

      // Tránh crash khi route không tồn tại; hiện màn báo lỗi thay vì
      // "black screen of death".
      onUnknownRoute: (settings) => MaterialPageRoute(
        builder: (context) => Scaffold(
          appBar: AppBar(title: const Text('Không tìm thấy trang')),
          body: Center(child: Text('Route "${settings.name}" không tồn tại.')),
        ),
      ),
    );
  }
}
