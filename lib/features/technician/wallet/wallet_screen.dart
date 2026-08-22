import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class WalletScreen extends StatelessWidget {
  const WalletScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> dummyTransactions = [
      {'title': 'Pipe Leakage Repair', 'amount': '৳ 500', 'date': 'Today, 2:30 PM', 'isDeduction': false},
      {'title': 'Platform Commission (10%)', 'amount': '-৳ 50', 'date': 'Today, 2:30 PM', 'isDeduction': true},
      {'title': 'AC Servicing', 'amount': '৳ 1200', 'date': 'Yesterday, 11:00 AM', 'isDeduction': false},
      {'title': 'Platform Commission (10%)', 'amount': '-৳ 120', 'date': 'Yesterday, 11:00 AM', 'isDeduction': true},
      {'title': 'Withdrawal to bKash', 'amount': '-৳ 1000', 'date': 'Aug 21, 2026', 'isDeduction': true},
      {'title': 'Electrical Wiring', 'amount': '৳ 2000', 'date': 'Aug 20, 2026', 'isDeduction': false},
      {'title': 'Platform Commission (10%)', 'amount': '-৳ 200', 'date': 'Aug 20, 2026', 'isDeduction': true},
    ];

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(title: Text('Wallet', style: TextStyle(color: Colors.black, fontSize: 18.sp)), backgroundColor: Colors.white, elevation: 1),
      body: ListView(
        padding: EdgeInsets.all(16.w),
        children: [
          Container(
            padding: EdgeInsets.all(20.w),
            decoration: BoxDecoration(color: Theme.of(context).colorScheme.primary, borderRadius: BorderRadius.circular(16.r)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Available Balance', style: TextStyle(color: Colors.white70, fontSize: 14.sp)),
                SizedBox(height: 8.h),
                Text('৳ 4,500', style: TextStyle(color: Colors.white, fontSize: 32.sp, fontWeight: FontWeight.bold)),
                SizedBox(height: 16.h),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Theme.of(context).colorScheme.primary,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
                  ),
                  child: Text('Withdraw Funds', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.sp)),
                )
              ],
            ),
          ),
          SizedBox(height: 24.h),
          Text('Recent Transactions', style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold)),
          SizedBox(height: 12.h),
          ...dummyTransactions.map((tx) => _buildTransactionItem(
                tx['title'], 
                tx['amount'], 
                tx['date'], 
                isDeduction: tx['isDeduction']
              )),
        ],
      ),
    );
  }

  Widget _buildTransactionItem(String title, String amount, String date, {bool isDeduction = false}) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [BoxShadow(color: Colors.grey.withAlpha(20), blurRadius: 4.r, offset: Offset(0, 2.h))],
      ),
      child: ListTile(
        contentPadding: EdgeInsets.zero,
        leading: CircleAvatar(
          radius: 24.r,
          backgroundColor: isDeduction ? Colors.red.withAlpha(25) : Colors.green.withAlpha(25),
          child: Icon(isDeduction ? Icons.arrow_upward : Icons.arrow_downward, color: isDeduction ? Colors.red : Colors.green, size: 24.sp),
        ),
        title: Text(title, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.sp)),
        subtitle: Text(date, style: TextStyle(fontSize: 12.sp, color: Colors.grey[600])),
        trailing: Text(amount, style: TextStyle(color: isDeduction ? Colors.red : Colors.green, fontWeight: FontWeight.bold, fontSize: 16.sp)),
      ),
    );
  }
}
