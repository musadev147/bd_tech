import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../technician/technician_list_screen.dart';

class ServiceCategoryScreen extends StatelessWidget {
  final String categoryName;
  const ServiceCategoryScreen({super.key, required this.categoryName});

  @override
  Widget build(BuildContext context) {
    // Mock Sub Services
    final subServices = [
      'Tap Repair',
      'Pipe Leakage',
      'Basin Installation',
      'Commode Repair',
      'Water Pump Service'
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(categoryName, style: TextStyle(color: Colors.black, fontSize: 18.sp)),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: ListView.separated(
        padding: EdgeInsets.all(16.w),
        itemCount: subServices.length,
        separatorBuilder: (context, index) => const Divider(),
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(subServices[index], style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16.sp)),
            subtitle: Text('Starts from ৳300 • 30 mins', style: TextStyle(fontSize: 13.sp)),
            trailing: Icon(Icons.arrow_forward_ios, size: 16.sp, color: Theme.of(context).colorScheme.primary),
            onTap: () {
              Get.to(() => const TechnicianListScreen());
            },
          );
        },
      ),
    );
  }
}
