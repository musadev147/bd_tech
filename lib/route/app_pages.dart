import 'package:get/get.dart';
import '../features/splash/unified_splash_screen.dart';

class AppPages {
  static const INITIAL = '/';

  static final routes = [
    GetPage(
      name: '/',
      page: () => const UnifiedSplashScreen(),
    ),
  ];
}
