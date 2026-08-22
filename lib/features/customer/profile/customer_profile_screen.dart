import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../role_selection/role_selection_screen.dart';
import 'complaint_screen.dart';

class CustomerProfileScreen extends StatelessWidget {
  const CustomerProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(title: Text('My Profile', style: TextStyle(color: Colors.black, fontSize: 18.sp)), backgroundColor: Colors.white, elevation: 1),
      body: ListView(
        padding: EdgeInsets.all(16.w),
        children: [
          Center(
            child: Stack(
              children: [
                CircleAvatar(radius: 50.r, backgroundColor: Colors.blue.withAlpha(25), child: Icon(Icons.person, size: 50.sp, color: Colors.blue)),
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: CircleAvatar(
                    radius: 16.r,
                    backgroundColor: Theme.of(context).colorScheme.primary,
                    child: Icon(Icons.edit, color: Colors.white, size: 16.sp),
                  ),
                )
              ],
            ),
          ),
          SizedBox(height: 16.h),
          Center(child: Text('Arif Rahman', style: TextStyle(fontSize: 24.sp, fontWeight: FontWeight.bold))),
          Center(child: Text('+880 1711223344', style: TextStyle(color: Colors.grey, fontSize: 14.sp))),
          SizedBox(height: 32.h),
          _buildProfileOption(Icons.location_on, 'Saved Addresses', 'Manage your locations', context),
          _buildProfileOption(Icons.history, 'Booking History', 'View past services', context),
          _buildProfileOption(Icons.favorite, 'Favorite Technicians', 'Quickly book again', context),
          _buildProfileOption(Icons.payment, 'Payment Methods', 'Manage cards and bKash', context),
          Divider(height: 32.h),
          Text('Settings & Support', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16.sp)),
          SizedBox(height: 16.h),
          _buildProfileOption(Icons.language, 'Language', 'English / বাংলা', context, isLanguage: true),
          _buildProfileOption(Icons.help_outline, 'Help & Support', 'FAQ & Customer Care', context, onTap: () {
            Get.to(() => const ComplaintScreen());
          }),
          const Divider(),
          ListTile(
            leading: Icon(Icons.logout, color: Colors.red, size: 24.sp),
            title: Text('Logout', style: TextStyle(color: Colors.red, fontSize: 16.sp, fontWeight: FontWeight.bold)),
            onTap: () {
              Get.offAll(() => const RoleSelectionScreen());
            },
          ),
        ],
      ),
    );
  }

  Widget _buildProfileOption(IconData icon, String title, String subtitle, BuildContext context, {VoidCallback? onTap, bool isLanguage = false}) {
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
      subtitle: Text(subtitle, style: TextStyle(fontSize: 12.sp, color: Colors.grey[600])),
      trailing: isLanguage 
          ? Switch(value: true, onChanged: (v){}, activeColor: Theme.of(context).colorScheme.primary)
          : Icon(Icons.arrow_forward_ios, size: 16.sp, color: Colors.grey),
      onTap: onTap ?? () {},
    );
  }
}
