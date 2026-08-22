import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../customer/auth/login_screen.dart' as customer_auth;
import '../technician/auth/login_screen.dart' as technician_auth;

class RoleSelectionScreen extends StatelessWidget {
  const RoleSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(24.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'How do you want to use ServiceBD?',
                style: TextStyle(fontSize: 24.sp, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 40.h),
              
              _buildRoleCard(
                context,
                title: 'I am a Customer',
                subtitle: 'Find technicians and book services',
                icon: Icons.person_search,
                color: Colors.blue,
                onTap: () {
                  Get.to(() => const customer_auth.LoginScreen());
                },
              ),
              SizedBox(height: 24.h),
              
              _buildRoleCard(
                context,
                title: 'I am a Technician',
                subtitle: 'Find jobs and earn money',
                icon: Icons.handyman,
                color: Colors.green,
                onTap: () {
                  Get.to(() => const technician_auth.LoginScreen());
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRoleCard(BuildContext context, {required String title, required String subtitle, required IconData icon, required Color color, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(24.w),
        decoration: BoxDecoration(
          color: color.withAlpha(25),
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: color.withAlpha(50), width: 2.w),
        ),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle, boxShadow: [BoxShadow(color: color.withAlpha(50), blurRadius: 8.r)]),
              child: Icon(icon, color: color, size: 32.sp),
            ),
            SizedBox(width: 16.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold, color: color)),
                  SizedBox(height: 4.h),
                  Text(subtitle, style: TextStyle(fontSize: 13.sp, color: Colors.black54)),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios, color: color, size: 20.sp),
          ],
        ),
      ),
    );
  }
}
