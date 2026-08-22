import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ComplaintScreen extends StatefulWidget {
  const ComplaintScreen({super.key});

  @override
  State<ComplaintScreen> createState() => _ComplaintScreenState();
}

class _ComplaintScreenState extends State<ComplaintScreen> {
  String? selectedReason;
  final List<String> reasons = [
    'Technician did not arrive',
    'Poor service quality',
    'Overcharged / Price issue',
    'Unprofessional behavior',
    'Damaged property',
    'Other'
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text('Report an Issue', style: TextStyle(color: Colors.black, fontSize: 18.sp)),
        backgroundColor: Colors.white,
        elevation: 1,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(24.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('We are sorry you had a bad experience. Please let us know what happened so we can help.', 
              style: TextStyle(color: Colors.black54, fontSize: 14.sp)
            ),
            SizedBox(height: 24.h),
            
            Text('Select a reason', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.sp)),
            SizedBox(height: 8.h),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              decoration: BoxDecoration(
                color: Colors.grey.withAlpha(25),
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(color: Colors.grey.withAlpha(50)),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: selectedReason,
                  isExpanded: true,
                  hint: Text('Choose the issue type', style: TextStyle(color: Colors.grey, fontSize: 14.sp)),
                  items: reasons.map((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value, style: TextStyle(fontSize: 14.sp)),
                    );
                  }).toList(),
                  onChanged: (newValue) {
                    setState(() {
                      selectedReason = newValue;
                    });
                  },
                ),
              ),
            ),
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
                maxLines: 5,
                style: TextStyle(fontSize: 14.sp),
                decoration: InputDecoration(
                  hintText: 'Please provide detailed information...',
                  hintStyle: TextStyle(color: Colors.grey, fontSize: 14.sp),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.all(16.w),
                ),
              ),
            ),
            SizedBox(height: 16.h),
            
            Text('Upload Evidence (Optional)', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.sp)),
            SizedBox(height: 8.h),
            Container(
              width: double.infinity,
              height: 100.h,
              decoration: BoxDecoration(
                color: Colors.grey.withAlpha(25),
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(color: Colors.grey.withAlpha(50)),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.cloud_upload, color: Colors.grey, size: 32.sp),
                  SizedBox(height: 8.h),
                  Text('Tap to upload images or videos', style: TextStyle(color: Colors.grey, fontSize: 12.sp)),
                ],
              ),
            ),
            
            SizedBox(height: 40.h),
            SizedBox(
              width: double.infinity,
              height: 50.h,
              child: ElevatedButton(
                onPressed: () {
                  Get.back();
                  Get.snackbar('Submitted', 'Your complaint has been submitted to the admin team.', backgroundColor: Colors.blue, colorText: Colors.white);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
                ),
                child: Text('Submit Complaint', style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
