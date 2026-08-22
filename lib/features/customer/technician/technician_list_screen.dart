import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'technician_profile_screen.dart';

class TechnicianListScreen extends StatelessWidget {
  const TechnicianListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Generate robust dummy data
    final List<Map<String, dynamic>> dummyTechs = [
      {'name': 'Rahim Uddin', 'rating': 4.9, 'jobs': 120, 'distance': '1.2 km', 'price': '৳500 /hr'},
      {'name': 'Karim Ali', 'rating': 4.7, 'jobs': 85, 'distance': '2.5 km', 'price': '৳400 /hr'},
      {'name': 'Jamal Bhuiyan', 'rating': 4.8, 'jobs': 200, 'distance': '3.0 km', 'price': '৳600 /hr'},
      {'name': 'Hasan Mahmud', 'rating': 4.5, 'jobs': 45, 'distance': '4.1 km', 'price': '৳350 /hr'},
      {'name': 'Salam Khan', 'rating': 4.6, 'jobs': 60, 'distance': '5.0 km', 'price': '৳450 /hr'},
    ];

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: Text('Available Technicians', style: TextStyle(color: Colors.black, fontSize: 18.sp)),
        backgroundColor: Colors.white,
        elevation: 1,
        iconTheme: const IconThemeData(color: Colors.black),
        actions: [
          IconButton(icon: Icon(Icons.filter_list, size: 24.sp), onPressed: () {}),
        ],
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(16.w),
        itemCount: dummyTechs.length,
        itemBuilder: (context, index) {
          final tech = dummyTechs[index];
          return Container(
            margin: EdgeInsets.only(bottom: 16.h),
            padding: EdgeInsets.all(16.w),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12.r),
              boxShadow: [BoxShadow(color: Colors.grey.withAlpha(20), blurRadius: 4.r, offset: Offset(0, 2.h))],
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 30.r,
                  backgroundColor: Colors.blue.withAlpha(25),
                  child: Icon(Icons.person, size: 30.sp, color: Colors.blue),
                ),
                SizedBox(width: 16.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        tech['name'], 
                        style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: 4.h),
                      Row(
                        children: [
                          Icon(Icons.star, color: Colors.orange, size: 16.sp),
                          SizedBox(width: 4.w),
                          Expanded(
                            child: Text(
                              '${tech['rating']} (${tech['jobs']} jobs)', 
                              style: TextStyle(color: Colors.grey[600], fontSize: 12.sp),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 4.h),
                      Row(
                        children: [
                          Icon(Icons.location_on, color: Colors.grey, size: 16.sp),
                          SizedBox(width: 4.w),
                          Expanded(
                            child: Text(
                              tech['distance'], 
                              style: TextStyle(color: Colors.grey[600], fontSize: 12.sp),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(tech['price'], style: TextStyle(fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.primary, fontSize: 14.sp)),
                    SizedBox(height: 12.h),
                    ElevatedButton(
                      onPressed: () {
                        Get.to(() => const TechnicianProfileScreen());
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Theme.of(context).colorScheme.primary,
                        foregroundColor: Colors.white,
                        minimumSize: Size(80.w, 36.h),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
                        padding: EdgeInsets.symmetric(horizontal: 12.w),
                      ),
                      child: Text('View', style: TextStyle(fontSize: 12.sp)),
                    ),
                  ],
                )
              ],
            ),
          );
        },
      ),
    );
  }
}
