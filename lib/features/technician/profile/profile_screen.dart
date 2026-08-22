import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../role_selection/role_selection_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text('Profile', style: TextStyle(color: Colors.black, fontSize: 18.sp)), 
        backgroundColor: Colors.white, 
        elevation: 1,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: ListView(
        padding: EdgeInsets.all(24.w),
        children: [
          Center(
            child: CircleAvatar(
              radius: 50.r, 
              backgroundColor: Colors.blue.withAlpha(25),
              child: Icon(Icons.person, size: 50.sp, color: Colors.blue)
            ),
          ),
          SizedBox(height: 16.h),
          Center(child: Text('Rahim Uddin', style: TextStyle(fontSize: 24.sp, fontWeight: FontWeight.bold))),
          Center(child: Text('Expert Plumber (Verified)', style: TextStyle(color: Colors.green, fontSize: 14.sp))),
          SizedBox(height: 32.h),
          
          _buildProfileOption(Icons.star, 'My Ratings', '4.8 / 5.0', context),
          _buildProfileOption(Icons.history, 'Service History', 'Completed 120 jobs', context),
          Divider(height: 32.h),
          
          Text('Settings & Support', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16.sp)),
          SizedBox(height: 16.h),
          _buildProfileOption(Icons.language, 'Language', 'English / বাংলা', context, isLanguage: true),
          _buildProfileOption(Icons.notifications_outlined, 'Notifications', 'On', context),
          _buildProfileOption(Icons.help_outline, 'Help & Support', 'Contact admin', context),
          
          Divider(height: 32.h),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Icon(Icons.logout, color: Colors.red, size: 24.sp),
            title: Text('Logout', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 16.sp)),
            onTap: () {
              Get.offAll(() => const RoleSelectionScreen());
            },
          ),
        ],
      ),
    );
  }

  Widget _buildProfileOption(IconData icon, String title, String subtitle, BuildContext context, {bool isLanguage = false}) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Container(
        padding: EdgeInsets.all(10.w),
        decoration: BoxDecoration(
          color: Colors.blue.withAlpha(25),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: Colors.blue, size: 20.sp),
      ),
      title: Text(title, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.sp)),
      subtitle: Text(subtitle, style: TextStyle(fontSize: 12.sp, color: Colors.black54)),
      trailing: isLanguage 
          ? Switch(value: true, onChanged: (v){}, activeColor: Theme.of(context).colorScheme.primary)
          : Icon(Icons.arrow_forward_ios, size: 16.sp, color: Colors.grey),
      onTap: () {},
    );
  }
}
