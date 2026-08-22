import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'location_selection_screen.dart';

class UnifiedSplashScreen extends StatefulWidget {
  const UnifiedSplashScreen({super.key});

  @override
  State<UnifiedSplashScreen> createState() => _UnifiedSplashScreenState();
}

class _UnifiedSplashScreenState extends State<UnifiedSplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      Get.offAll(() => const LocationSelectionScreen());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.handyman, size: 80.sp, color: Colors.blue),
            SizedBox(height: 16.h),
            Text(
              'ServiceBD',
              style: TextStyle(fontSize: 32.sp, fontWeight: FontWeight.bold, color: Colors.blue),
            ),
            SizedBox(height: 8.h),
            Text('One Platform. All Solutions.', style: TextStyle(fontSize: 16.sp, color: Colors.grey[600])),
          ],
        ),
      ),
    );
  }
}
