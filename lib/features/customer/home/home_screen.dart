import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../services/service_category_screen.dart';
import '../../common/notifications/notification_screen.dart';
import '../booking/emergency_booking_screen.dart';
import '../technician/technician_profile_screen.dart'; // We'll assume clicking a top tech goes here

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Current Location',
              style: TextStyle(fontSize: 12.sp, color: Colors.grey[600], fontWeight: FontWeight.normal),
            ),
            Row(
              children: [
                Icon(Icons.location_on, color: Colors.blue, size: 16.sp),
                SizedBox(width: 4.w),
                Text(
                  'Mirpur, Dhaka',
                  style: TextStyle(fontSize: 14.sp, color: Colors.black87, fontWeight: FontWeight.bold),
                ),
                Icon(Icons.keyboard_arrow_down, color: Colors.black54, size: 20.sp),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.notifications_none, color: Colors.black87, size: 24.sp),
            onPressed: () {
              Get.to(() => const NotificationScreen());
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Search Bar
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12.r),
                  boxShadow: [BoxShadow(color: Colors.grey.withAlpha(25), spreadRadius: 1.r, blurRadius: 4.r, offset: Offset(0, 2.h))],
                ),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Search for services or technicians...',
                    hintStyle: TextStyle(color: Colors.grey[400], fontSize: 14.sp),
                    prefixIcon: Icon(Icons.search, color: Colors.grey, size: 20.sp),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
                  ),
                ),
              ),
              SizedBox(height: 24.h),

              // Emergency Banner
              GestureDetector(
                onTap: () {
                  Get.to(() => const EmergencyBookingScreen());
                },
                child: Container(
                  padding: EdgeInsets.all(16.w),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(colors: [Color(0xFFE53935), Color(0xFFEF5350)], begin: Alignment.topLeft, end: Alignment.bottomRight),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.warning_amber_rounded, color: Colors.white, size: 32.sp),
                      SizedBox(width: 16.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Emergency Service?', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16.sp)),
                            SizedBox(height: 4.h),
                            Text('Get a technician in 30 minutes!', style: TextStyle(color: Colors.white70, fontSize: 13.sp)),
                          ],
                        ),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          Get.to(() => const EmergencyBookingScreen());
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.red,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.r)),
                          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                          minimumSize: Size(0, 32.h),
                        ),
                        child: Text('Book Now', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12.sp)),
                      )
                    ],
                  ),
                ),
              ),SizedBox(height: 12.h),

              // Categories Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('All Services', style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold)),
                  TextButton(onPressed: () {}, child: Text('See All', style: TextStyle(fontSize: 14.sp))),
                ],
              ),
              SizedBox(height: 12.h),

              // Categories Grid
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 4,
                mainAxisSpacing: 16.h,
                crossAxisSpacing: 16.w,
                childAspectRatio: 0.7,
                children: [
                  _buildCategoryItem(context, Icons.plumbing, 'Plumbing', Colors.blue),
                  _buildCategoryItem(context, Icons.electrical_services, 'Electrical', Colors.orange),
                  _buildCategoryItem(context, Icons.ac_unit, 'AC Repair', Colors.lightBlue),
                  _buildCategoryItem(context, Icons.cleaning_services, 'Cleaning', Colors.green),
                  _buildCategoryItem(context, Icons.carpenter, 'Carpenter', Colors.brown),
                  _buildCategoryItem(context, Icons.format_paint, 'Painter', Colors.purple),
                  _buildCategoryItem(context, Icons.microwave, 'Appliance', Colors.redAccent),
                  _buildCategoryItem(context, Icons.more_horiz, 'More', Colors.grey),
                ],
              ),
              
              SizedBox(height: 32.h),
              Text('Top Rated Technicians', style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold)),
              SizedBox(height: 16.h),
              _buildTopTechnicianList(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryItem(BuildContext context, IconData icon, String label, Color color) {
    return GestureDetector(
      onTap: () {
        if (label != 'More') {
          Get.to(() => ServiceCategoryScreen(categoryName: label));
        }
      },
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.all(12.w),
              decoration: BoxDecoration(color: color.withAlpha(25), shape: BoxShape.circle),
              child: Icon(icon, color: color, size: 28.sp),
            ),
            SizedBox(height: 8.h),
            Text(label, style: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w500), textAlign: TextAlign.center, maxLines: 1),
          ],
        ),
      ),
    );
  }

  Widget _buildTopTechnicianList() {
    final List<Map<String, dynamic>> topTechs = [
      {'name': 'Rahim Uddin', 'skill': 'Expert Plumber', 'rating': 4.9, 'jobs': 120},
      {'name': 'Karim Ali', 'skill': 'AC Technician', 'rating': 4.8, 'jobs': 85},
      {'name': 'Sabbir Hossain', 'skill': 'Electrician', 'rating': 4.7, 'jobs': 200},
    ];

    return SizedBox(
      height: 140.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: topTechs.length,
        separatorBuilder: (context, index) => SizedBox(width: 16.w),
        itemBuilder: (context, index) {
          final tech = topTechs[index];
          return GestureDetector(
            onTap: () => Get.to(() => const TechnicianProfileScreen()),
            child: Container(
              width: 200.w,
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(color: Colors.grey.withAlpha(50)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleAvatar(backgroundColor: Colors.blue.withAlpha(25), radius: 24.r, child: Icon(Icons.person, color: Colors.blue, size: 24.sp)),
                      SizedBox(width: 12.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(tech['name'], style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.sp), maxLines: 1, overflow: TextOverflow.ellipsis),
                            Text(tech['skill'], style: TextStyle(color: Colors.grey, fontSize: 12.sp)),
                          ],
                        ),
                      )
                    ],
                  ),
                  Spacer(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(children: [Icon(Icons.star, color: Colors.orange, size: 16.sp), SizedBox(width: 4.w), Text('${tech['rating']}', style: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.bold))]),
                      Text('${tech['jobs']} Jobs', style: TextStyle(fontSize: 12.sp, color: Colors.blue)),
                    ],
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
