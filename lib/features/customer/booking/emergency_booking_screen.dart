import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../home/main_layout.dart';
import 'booking_status_screen.dart';

class EmergencyBookingScreen extends StatelessWidget {
  const EmergencyBookingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text('Emergency Service', style: TextStyle(color: Colors.white, fontSize: 18.sp)),
        backgroundColor: Colors.red,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(24.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                color: Colors.red.withAlpha(25),
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(color: Colors.red.withAlpha(50)),
              ),
              child: Row(
                children: [
                  Icon(Icons.warning_amber_rounded, color: Colors.red, size: 32.sp),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Text(
                      'Emergency requests are dispatched to the nearest available technicians immediately. Extra charges may apply.',
                      style: TextStyle(fontSize: 12.sp, color: Colors.red[900]),
                    ),
                  )
                ],
              ),
            ),
            SizedBox(height: 24.h),
            
            Text('What is the emergency?', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16.sp)),
            SizedBox(height: 8.h),
            _buildDropdown(),
            SizedBox(height: 16.h),
            
            Text('Describe the issue', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.sp)),
            SizedBox(height: 8.h),
            Container(
              decoration: BoxDecoration(
                color: Colors.grey.withAlpha(25),
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(color: Colors.grey.withAlpha(50)),
              ),
              child: TextField(
                maxLines: 4,
                style: TextStyle(fontSize: 14.sp),
                decoration: InputDecoration(
                  hintText: 'E.g. The water pipe burst and water is flooding the kitchen.',
                  hintStyle: TextStyle(color: Colors.grey, fontSize: 14.sp),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.all(16.w),
                ),
              ),
            ),
            SizedBox(height: 16.h),
            
            Text('Confirm Location', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.sp)),
            SizedBox(height: 8.h),
            Container(
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                color: Colors.grey.withAlpha(25),
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(color: Colors.grey.withAlpha(50)),
              ),
              child: Row(
                children: [
                  Icon(Icons.location_on, color: Colors.red, size: 24.sp),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Current Location', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.sp)),
                        Text('House 12, Road 5, Mirpur 10', style: TextStyle(fontSize: 12.sp, color: Colors.black54)),
                      ],
                    ),
                  ),
                  TextButton(onPressed: () {}, child: const Text('Change'))
                ],
              ),
            ),
            SizedBox(height: 40.h),
            
            SizedBox(
              width: double.infinity,
              height: 50.h,
              child: ElevatedButton(
                onPressed: () {
                  Get.snackbar(
                    'Searching Technician',
                    'Finding the nearest available technician for your emergency...',
                    backgroundColor: Colors.orange,
                    colorText: Colors.white,
                    duration: const Duration(seconds: 3),
                  );
                  Future.delayed(const Duration(seconds: 2), () {
                    Get.to(() => const BookingStatusScreen());
                  });
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
                ),
                child: Text('Find Technician Now', style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDropdown() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      decoration: BoxDecoration(
        color: Colors.grey.withAlpha(25),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: Colors.grey.withAlpha(50)),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          isExpanded: true,
          hint: Text('Select Service', style: TextStyle(color: Colors.grey, fontSize: 14.sp)),
          items: ['Plumbing / Pipe Burst', 'Electrical / Short Circuit', 'AC / Gas Leak', 'Other'].map((String value) {
            return DropdownMenuItem<String>(
              value: value,
              child: Text(value, style: TextStyle(fontSize: 14.sp)),
            );
          }).toList(),
          onChanged: (newValue) {},
        ),
      ),
    );
  }
}
