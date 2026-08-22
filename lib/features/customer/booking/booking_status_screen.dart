import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../home/main_layout.dart';
import '../chat/chat_screen.dart';

class BookingStatusScreen extends StatelessWidget {
  const BookingStatusScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: Text('Booking Status', style: TextStyle(color: Colors.black, fontSize: 18.sp)), 
        backgroundColor: Colors.white, 
        elevation: 1,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.w),
        child: Column(
          children: [
            // Technician Info Card
            Container(
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16.r),
                boxShadow: [BoxShadow(color: Colors.grey.withAlpha(20), blurRadius: 4.r, offset: Offset(0, 2.h))],
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      CircleAvatar(radius: 24.r, backgroundColor: Colors.blue.withAlpha(25), child: Icon(Icons.person, color: Colors.blue, size: 24.sp)),
                      SizedBox(width: 12.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Karim Ali', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16.sp)),
                            SizedBox(height: 4.h),
                            Row(
                              children: [
                                Icon(Icons.star, color: Colors.orange, size: 14.sp),
                                SizedBox(width: 4.w),
                                Text('4.8 (85 jobs)', style: TextStyle(color: Colors.black54, fontSize: 12.sp)),
                              ],
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                        decoration: BoxDecoration(color: Colors.green.withAlpha(25), borderRadius: BorderRadius.circular(16.r)),
                        child: Text('On the way', style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold, fontSize: 12.sp)),
                      )
                    ],
                  ),
                  SizedBox(height: 16.h),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () {
                            Get.to(() => const ChatScreen());
                          },
                          icon: Icon(Icons.chat_bubble_outline, size: 18.sp),
                          label: Text('Chat', style: TextStyle(fontSize: 14.sp)),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Theme.of(context).colorScheme.primary,
                            side: BorderSide(color: Theme.of(context).colorScheme.primary),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
                          ),
                        ),
                      ),
                      SizedBox(width: 16.w),
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () {},
                          icon: Icon(Icons.call, size: 18.sp),
                          label: Text('Call', style: TextStyle(fontSize: 14.sp)),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
                          ),
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
            SizedBox(height: 24.h),

            // OTP Card (For customer to share with tech)
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(20.w),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary.withAlpha(25),
                borderRadius: BorderRadius.circular(16.r),
                border: Border.all(color: Theme.of(context).colorScheme.primary.withAlpha(50)),
              ),
              child: Column(
                children: [
                  Text('Start Job OTP', style: TextStyle(fontSize: 14.sp, color: Colors.black87)),
                  SizedBox(height: 8.h),
                  Text('4821', style: TextStyle(fontSize: 32.sp, fontWeight: FontWeight.bold, letterSpacing: 4.w, color: Theme.of(context).colorScheme.primary)),
                  SizedBox(height: 4.h),
                  Text('Share this PIN with technician to start work', style: TextStyle(fontSize: 12.sp, color: Colors.black54)),
                ],
              ),
            ),
            SizedBox(height: 24.h),

            // Tracking / Map Placeholder
            Container(
              height: 200.h,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(16.r),
              ),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.map, size: 48.sp, color: Colors.grey),
                    SizedBox(height: 8.h),
                    Text('Map Tracking View', style: TextStyle(color: Colors.grey[600], fontWeight: FontWeight.bold, fontSize: 14.sp)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(16.w),
          child: SizedBox(
            width: double.infinity,
            height: 50.h,
            child: OutlinedButton(
              onPressed: () {
                Get.offAll(() => const MainLayout());
              },
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.red,
                side: const BorderSide(color: Colors.red),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r))
              ),
              child: Text('Cancel Request', style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold)),
            ),
          ),
        ),
      ),
    );
  }
}
