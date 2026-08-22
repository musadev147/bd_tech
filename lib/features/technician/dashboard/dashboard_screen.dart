import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../jobs/quotation_form_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  bool isOnline = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text('Dashboard', style: TextStyle(color: Colors.black, fontSize: 18.sp)),
        actions: [
          Row(
            children: [
              Text(isOnline ? 'Online' : 'Offline', 
                style: TextStyle(color: isOnline ? Colors.green : Colors.grey, fontWeight: FontWeight.bold, fontSize: 14.sp)),
              Switch(
                value: isOnline,
                activeColor: Colors.green,
                onChanged: (val) {
                  setState(() {
                    isOnline = val;
                  });
                },
              ),
            ],
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Earning Summary
            Container(
              padding: EdgeInsets.all(20.w),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary,
                borderRadius: BorderRadius.circular(16.r),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Today\'s Earnings', style: TextStyle(color: Colors.white70, fontSize: 14.sp)),
                      SizedBox(height: 4.h),
                      Text('৳ 1,450', style: TextStyle(color: Colors.white, fontSize: 32.sp, fontWeight: FontWeight.bold)),
                    ],
                  ),
                  Container(
                    padding: EdgeInsets.all(12.w),
                    decoration: BoxDecoration(
                      color: Colors.white.withAlpha(50),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.account_balance_wallet, color: Colors.white, size: 32.sp),
                  )
                ],
              ),
            ),
            SizedBox(height: 24.h),
            
            // Stats Grid
            Row(
              children: [
                Expanded(child: _buildStatCard('3', 'Completed Jobs', Colors.blue)),
                SizedBox(width: 16.w),
                Expanded(child: _buildStatCard('4.8', 'Avg Rating', Colors.orange)),
              ],
            ),
            SizedBox(height: 24.h),

            // New Job Request (Mock)
            if (isOnline) ...[
              Text('New Requests', style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold)),
              SizedBox(height: 12.h),
              _buildJobRequestCard(
                context: context,
                title: 'Pipe Leakage Repair',
                location: 'House 12, Mirpur 10 (1.2 km away)',
                time: '2 mins ago',
                isEmergency: true,
              ),
              SizedBox(height: 16.h),
              _buildJobRequestCard(
                context: context,
                title: 'AC Gas Refill',
                location: 'Block C, Banani (3.5 km away)',
                time: '15 mins ago',
                isEmergency: false,
              ),
            ] else ...[
              Center(
                child: Padding(
                  padding: EdgeInsets.all(32.w),
                  child: Text('You are offline. Go online to receive job requests.', textAlign: TextAlign.center, style: TextStyle(color: Colors.grey, fontSize: 14.sp)),
                ),
              )
            ]
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(String value, String title, Color color) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [BoxShadow(color: Colors.grey.withAlpha(25), blurRadius: 4.r, offset: Offset(0, 2.h))]
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(value, style: TextStyle(fontSize: 24.sp, fontWeight: FontWeight.bold, color: color)),
          SizedBox(height: 4.h),
          Text(title, style: TextStyle(color: Colors.black54, fontSize: 13.sp)),
        ],
      ),
    );
  }

  Widget _buildJobRequestCard({required BuildContext context, required String title, required String location, required String time, required bool isEmergency}) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: Theme.of(context).colorScheme.primary.withAlpha(100), width: 2.w),
        boxShadow: [BoxShadow(color: Theme.of(context).colorScheme.primary.withAlpha(50), blurRadius: 8.r, spreadRadius: 1.r)]
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              if (isEmergency)
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
                  decoration: BoxDecoration(
                    color: Colors.red.withAlpha(25),
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: Text('Emergency', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 12.sp)),
                )
              else 
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
                  decoration: BoxDecoration(
                    color: Colors.blue.withAlpha(25),
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: Text('Normal', style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold, fontSize: 12.sp)),
                ),
              Text(time, style: TextStyle(color: Colors.grey, fontSize: 12.sp)),
            ],
          ),
          SizedBox(height: 12.h),
          Text(title, style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold)),
          SizedBox(height: 4.h),
          Row(
            children: [
              Icon(Icons.location_on, size: 16.sp, color: Colors.grey),
              SizedBox(width: 4.w),
              Expanded(child: Text(location, style: TextStyle(color: Colors.black54, fontSize: 13.sp), maxLines: 1, overflow: TextOverflow.ellipsis)),
            ],
          ),
          SizedBox(height: 16.h),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(foregroundColor: Colors.red, side: const BorderSide(color: Colors.red), padding: EdgeInsets.symmetric(vertical: 12.h)),
                  child: Text('Reject', style: TextStyle(fontSize: 14.sp)),
                ),
              ),
              SizedBox(width: 16.w),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    Get.to(() => const QuotationFormScreen());
                  },
                  style: ElevatedButton.styleFrom(backgroundColor: Theme.of(context).colorScheme.primary, foregroundColor: Colors.white, padding: EdgeInsets.symmetric(vertical: 12.h)),
                  child: Text('Accept', style: TextStyle(fontSize: 14.sp)),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
