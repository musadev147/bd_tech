import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../dashboard/main_layout.dart';

class TechnicianCompleteProfileScreen extends StatefulWidget {
  const TechnicianCompleteProfileScreen({super.key});

  @override
  State<TechnicianCompleteProfileScreen> createState() => _TechnicianCompleteProfileScreenState();
}

class _TechnicianCompleteProfileScreenState extends State<TechnicianCompleteProfileScreen> {
  String? selectedSkill;
  final List<String> skills = [
    'Plumbing',
    'Electrical',
    'AC Repair',
    'Carpenter',
    'Appliance Repair',
    'Cleaning',
    'Painter'
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text('Complete Profile', style: TextStyle(color: Colors.black, fontSize: 18.sp)),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(24.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Stack(
                children: [
                  CircleAvatar(
                    radius: 50.r,
                    backgroundColor: Colors.grey[200],
                    child: Icon(Icons.add_a_photo, size: 40.sp, color: Colors.grey),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: CircleAvatar(
                      radius: 16.r,
                      backgroundColor: Theme.of(context).colorScheme.primary,
                      child: Icon(Icons.edit, size: 16.sp, color: Colors.white),
                    ),
                  )
                ],
              ),
            ),
            SizedBox(height: 32.h),
            
            Text('Full Name', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.sp)),
            SizedBox(height: 8.h),
            _buildTextField('Enter your full name'),
            SizedBox(height: 16.h),

            Text('Primary Skill / Category', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.sp)),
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
                  value: selectedSkill,
                  isExpanded: true,
                  hint: Text('Select your main service', style: TextStyle(color: Colors.grey, fontSize: 14.sp)),
                  items: skills.map((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value, style: TextStyle(fontSize: 14.sp)),
                    );
                  }).toList(),
                  onChanged: (newValue) {
                    setState(() {
                      selectedSkill = newValue;
                    });
                  },
                ),
              ),
            ),
            SizedBox(height: 16.h),

            Text('Years of Experience', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.sp)),
            SizedBox(height: 8.h),
            _buildTextField('e.g. 5', keyboardType: TextInputType.number),
            SizedBox(height: 16.h),

            Text('NID Number', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.sp)),
            SizedBox(height: 8.h),
            _buildTextField('Enter your 10 or 17 digit NID', keyboardType: TextInputType.number),
            
            SizedBox(height: 40.h),
            SizedBox(
              width: double.infinity,
              height: 50.h,
              child: ElevatedButton(
                onPressed: () {
                  Get.offAll(() => const MainLayout());
                  Get.snackbar('Success', 'Profile created successfully!', backgroundColor: Colors.green, colorText: Colors.white);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
                ),
                child: Text('Submit & Continue', style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(String hint, {TextInputType keyboardType = TextInputType.text}) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey.withAlpha(25),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: Colors.grey.withAlpha(50)),
      ),
      child: TextField(
        keyboardType: keyboardType,
        style: TextStyle(fontSize: 14.sp),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(color: Colors.grey, fontSize: 14.sp),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
        ),
      ),
    );
  }
}
