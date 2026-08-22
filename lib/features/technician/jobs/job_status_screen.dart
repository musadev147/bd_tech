import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../dashboard/main_layout.dart';

class JobStatusScreen extends StatefulWidget {
  const JobStatusScreen({super.key});

  @override
  State<JobStatusScreen> createState() => _JobStatusScreenState();
}

class _JobStatusScreenState extends State<JobStatusScreen> {
  int currentStep = 0; // 0: On the way, 1: Arrived/OTP, 2: Working, 3: Done

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: Text('Active Job', style: TextStyle(color: Colors.black, fontSize: 18.sp)), 
        backgroundColor: Colors.white, 
        elevation: 1,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.w),
        child: Column(
          children: [
            // Job Summary Card
            Container(
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16.r),
                boxShadow: [BoxShadow(color: Colors.grey.withAlpha(20), blurRadius: 4.r, offset: Offset(0, 2.h))],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
                        decoration: BoxDecoration(color: Colors.blue.withAlpha(25), borderRadius: BorderRadius.circular(12.r)),
                        child: Text('Pipe Leakage Repair', style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold, fontSize: 12.sp)),
                      ),
                      Text('৳ 500', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16.sp, color: Theme.of(context).colorScheme.primary)),
                    ],
                  ),
                  SizedBox(height: 16.h),
                  Row(
                    children: [
                      CircleAvatar(radius: 20.r, backgroundColor: Colors.grey[200], child: Icon(Icons.person, color: Colors.grey, size: 20.sp)),
                      SizedBox(width: 12.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Arif Rahman (Customer)', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.sp)),
                            SizedBox(height: 4.h),
                            Row(
                              children: [
                                Icon(Icons.location_on, size: 14.sp, color: Colors.grey),
                                SizedBox(width: 4.w),
                                Expanded(child: Text('House 12, Road 5, Mirpur 10', style: TextStyle(fontSize: 12.sp, color: Colors.black54), maxLines: 1)),
                              ],
                            ),
                          ],
                        ),
                      ),
                      IconButton(icon: Icon(Icons.call, color: Colors.green, size: 24.sp), onPressed: () {}),
                    ],
                  )
                ],
              ),
            ),
            SizedBox(height: 24.h),

            // Timeline
            Container(
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16.r),
                boxShadow: [BoxShadow(color: Colors.grey.withAlpha(20), blurRadius: 4.r, offset: Offset(0, 2.h))],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Job Progress', style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold)),
                  SizedBox(height: 16.h),
                  _buildTimelineStep(Icons.directions_car, 'On the way', 'Traveling to customer', isActive: currentStep >= 0, isCurrent: currentStep == 0),
                  _buildTimelineLine(),
                  _buildTimelineStep(Icons.pin, 'Verify OTP', 'Ask customer for OTP to start', isActive: currentStep >= 1, isCurrent: currentStep == 1),
                  _buildTimelineLine(),
                  _buildTimelineStep(Icons.build, 'Working', 'Job is in progress', isActive: currentStep >= 2, isCurrent: currentStep == 2),
                  _buildTimelineLine(),
                  _buildTimelineStep(Icons.check_circle, 'Completed', 'Collect cash or verify payment', isActive: currentStep >= 3, isCurrent: currentStep == 3),
                ],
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
            child: ElevatedButton(
              onPressed: () {
                if (currentStep < 3) {
                  setState(() => currentStep++);
                } else {
                  Get.offAll(() => const MainLayout());
                  Get.snackbar('Success', 'Job completed successfully!', backgroundColor: Colors.green, colorText: Colors.white);
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.primary, 
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r))
              ),
              child: Text(_getButtonText(), style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold)),
            ),
          ),
        ),
      ),
    );
  }

  String _getButtonText() {
    switch (currentStep) {
      case 0: return 'I have Arrived';
      case 1: return 'Enter OTP & Start Work';
      case 2: return 'Finish Work';
      case 3: return 'Collect ৳500 & Complete';
      default: return 'Next';
    }
  }

  Widget _buildTimelineStep(IconData icon, String title, String subtitle, {bool isActive = false, bool isCurrent = false}) {
    Color iconColor = isActive ? Theme.of(context).colorScheme.primary : Colors.grey;
    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(12.w),
          decoration: BoxDecoration(color: isCurrent ? iconColor : iconColor.withAlpha(25), shape: BoxShape.circle),
          child: Icon(icon, color: isCurrent ? Colors.white : iconColor, size: 24.sp),
        ),
        SizedBox(width: 16.w),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.sp, color: isActive ? Colors.black : Colors.grey)),
            SizedBox(height: 2.h),
            Text(subtitle, style: TextStyle(fontSize: 12.sp, color: Colors.black54)),
          ],
        )
      ],
    );
  }

  Widget _buildTimelineLine() {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(margin: EdgeInsets.only(left: 23.w, top: 4.h, bottom: 4.h), height: 20.h, width: 2.w, color: Colors.grey.withAlpha(100)),
    );
  }
}
