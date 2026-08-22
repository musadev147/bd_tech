import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'booking_status_screen.dart';

class BookingScreen extends StatelessWidget {
  const BookingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text('Book Service', style: TextStyle(color: Colors.black, fontSize: 18.sp)),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(24.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Describe your problem', style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold)),
            SizedBox(height: 12.h),
            Container(
              decoration: BoxDecoration(
                color: Colors.grey.withAlpha(25),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: TextField(
                maxLines: 4,
                style: TextStyle(fontSize: 14.sp),
                decoration: InputDecoration(
                  hintText: 'e.g., Bathroom tap is leaking heavily...',
                  hintStyle: TextStyle(color: Colors.grey, fontSize: 14.sp),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.all(16.w),
                ),
              ),
            ),
            SizedBox(height: 16.h),
            OutlinedButton.icon(
              onPressed: () {},
              icon: Icon(Icons.add_a_photo, size: 18.sp),
              label: Text('Add Photo (Optional)', style: TextStyle(fontSize: 14.sp)),
              style: OutlinedButton.styleFrom(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
              ),
            ),
            SizedBox(height: 32.h),
            
            Text('Service Address', style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold)),
            SizedBox(height: 12.h),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.location_on, color: Colors.blue, size: 24.sp),
              title: Text('Home', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.sp)),
              subtitle: Text('House 12, Road 5, Mirpur 10, Dhaka', style: TextStyle(fontSize: 12.sp)),
              trailing: TextButton(onPressed: () {}, child: Text('Change', style: TextStyle(fontSize: 14.sp))),
            ),
            SizedBox(height: 24.h),
            
            Text('Preferred Date & Time', style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold)),
            SizedBox(height: 12.h),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {},
                    icon: Icon(Icons.calendar_today, size: 16.sp),
                    label: Text('Today', style: TextStyle(fontSize: 14.sp)),
                    style: OutlinedButton.styleFrom(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r))),
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {},
                    icon: Icon(Icons.access_time, size: 16.sp),
                    label: Text('04:00 PM', style: TextStyle(fontSize: 14.sp)),
                    style: OutlinedButton.styleFrom(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r))),
                  ),
                ),
              ],
            ),
            SizedBox(height: 32.h),

            // Promo Code Section
            Text('Promo & Coupon', style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold)),
            SizedBox(height: 12.h),
            Row(
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.grey.withAlpha(25),
                      borderRadius: BorderRadius.circular(8.r),
                      border: Border.all(color: Colors.grey.withAlpha(50)),
                    ),
                    child: TextField(
                      style: TextStyle(fontSize: 14.sp),
                      decoration: InputDecoration(
                        hintText: 'Have a promo code?',
                        hintStyle: TextStyle(color: Colors.grey, fontSize: 14.sp),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 12.w),
                ElevatedButton(
                  onPressed: () {
                    Get.snackbar('Promo Applied', 'Promo code applied successfully!', backgroundColor: Colors.green, colorText: Colors.white);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Theme.of(context).colorScheme.primary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
                    padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
                  ),
                  child: Text('Apply', style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.bold)),
                )
              ],
            ),
            SizedBox(height: 100.h),
          ],
        ),
      ),
      bottomSheet: Container(
        padding: EdgeInsets.all(24.w),
        color: Colors.white,
        child: SizedBox(
          width: double.infinity,
          height: 50.h,
          child: ElevatedButton(
            onPressed: () {
              Get.offAll(() => const BookingStatusScreen());
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.primary,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
            ),
            child: Text('Confirm Booking', style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold)),
          ),
        ),
      ),
    );
  }
}
