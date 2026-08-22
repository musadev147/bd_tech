import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Dummy Data
    final notifications = [
      {'title': 'Booking Accepted!', 'desc': 'Rahim Uddin has accepted your Plumbing request.', 'time': '5 mins ago', 'icon': Icons.check_circle, 'color': Colors.green},
      {'title': 'Technician on the way', 'desc': 'The technician is traveling to your location.', 'time': '10 mins ago', 'icon': Icons.directions_car, 'color': Colors.blue},
      {'title': 'Promo 50% Off!', 'desc': 'Use code WELCOME50 on your first AC Service.', 'time': '2 hours ago', 'icon': Icons.local_offer, 'color': Colors.orange},
      {'title': 'Payment Successful', 'desc': 'Paid ৳500 for Pipe Leakage Repair.', 'time': '1 day ago', 'icon': Icons.payment, 'color': Colors.purple},
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text('Notifications', style: TextStyle(color: Colors.black, fontSize: 18.sp)),
        backgroundColor: Colors.white,
        elevation: 1,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: ListView.separated(
        padding: EdgeInsets.all(16.w),
        itemCount: notifications.length,
        separatorBuilder: (context, index) => Divider(color: Colors.grey[200]),
        itemBuilder: (context, index) {
          final item = notifications[index];
          return ListTile(
            contentPadding: EdgeInsets.zero,
            leading: CircleAvatar(
              backgroundColor: (item['color'] as Color).withAlpha(25),
              child: Icon(item['icon'] as IconData, color: item['color'] as Color),
            ),
            title: Text(item['title'] as String, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.sp)),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 4.h),
                Text(item['desc'] as String, style: TextStyle(fontSize: 12.sp, color: Colors.black87)),
                SizedBox(height: 4.h),
                Text(item['time'] as String, style: TextStyle(fontSize: 10.sp, color: Colors.grey)),
              ],
            ),
          );
        },
      ),
    );
  }
}
