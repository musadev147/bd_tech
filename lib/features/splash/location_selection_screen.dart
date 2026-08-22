import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../role_selection/role_selection_screen.dart';

class LocationSelectionScreen extends StatefulWidget {
  const LocationSelectionScreen({super.key});

  @override
  State<LocationSelectionScreen> createState() => _LocationSelectionScreenState();
}

class _LocationSelectionScreenState extends State<LocationSelectionScreen> {
  String? selectedCity;
  String? selectedArea;

  final List<String> cities = ['Dhaka', 'Chattogram', 'Sylhet', 'Rajshahi'];
  final Map<String, List<String>> areas = {
    'Dhaka': ['Mirpur', 'Uttara', 'Dhanmondi', 'Gulshan', 'Banani'],
    'Chattogram': ['Agrabad', 'GEC Circle', 'Halishahar'],
    'Sylhet': ['Zindabazar', 'Uposhohor', 'Ambarkhana'],
    'Rajshahi': ['Shaheb Bazar', 'Motihar', 'Talaimari'],
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(24.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 40.h),
              Icon(Icons.location_on, size: 60.sp, color: Theme.of(context).colorScheme.primary),
              SizedBox(height: 16.h),
              Text(
                'Where do you need service?',
                style: TextStyle(fontSize: 24.sp, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8.h),
              Text(
                'Select your location to find nearby technicians.',
                style: TextStyle(fontSize: 14.sp, color: Colors.black54),
              ),
              SizedBox(height: 40.h),
              
              // City Dropdown
              Text('Select City', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.sp)),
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
                    value: selectedCity,
                    isExpanded: true,
                    hint: Text('Choose your city', style: TextStyle(color: Colors.grey, fontSize: 14.sp)),
                    items: cities.map((String value) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child: Text(value, style: TextStyle(fontSize: 14.sp)),
                      );
                    }).toList(),
                    onChanged: (newValue) {
                      setState(() {
                        selectedCity = newValue;
                        selectedArea = null; // Reset area
                      });
                    },
                  ),
                ),
              ),
              SizedBox(height: 24.h),

              // Area Dropdown
              Text('Select Area', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.sp)),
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
                    value: selectedArea,
                    isExpanded: true,
                    hint: Text('Choose your area', style: TextStyle(color: Colors.grey, fontSize: 14.sp)),
                    items: selectedCity != null
                        ? areas[selectedCity]!.map((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(value, style: TextStyle(fontSize: 14.sp)),
                            );
                          }).toList()
                        : [],
                    onChanged: (newValue) {
                      setState(() {
                        selectedArea = newValue;
                      });
                    },
                  ),
                ),
              ),
              
              Spacer(),
              
              SizedBox(
                width: double.infinity,
                height: 50.h,
                child: ElevatedButton(
                  onPressed: (selectedCity != null && selectedArea != null)
                      ? () {
                          Get.to(() => const RoleSelectionScreen());
                        }
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Theme.of(context).colorScheme.primary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
                  ),
                  child: Text('Continue', style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold)),
                ),
              ),
              SizedBox(height: 16.h),
              Center(
                child: TextButton.icon(
                  onPressed: () {
                    // Mock auto detect
                    Get.snackbar('Location', 'Auto-detecting location... (Mock)', backgroundColor: Colors.blue, colorText: Colors.white);
                  },
                  icon: Icon(Icons.my_location, size: 18.sp),
                  label: Text('Use Current Location', style: TextStyle(fontSize: 14.sp)),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
