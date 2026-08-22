import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../review/review_screen.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  String selectedMethod = 'Cash';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text('Payment', style: TextStyle(color: Colors.black, fontSize: 18.sp)),
        backgroundColor: Colors.white,
        elevation: 1,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(24.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Invoice Summary
            Container(
              padding: EdgeInsets.all(20.w),
              decoration: BoxDecoration(
                color: Colors.grey[50],
                borderRadius: BorderRadius.circular(16.r),
                border: Border.all(color: Colors.grey[200]!),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Invoice Summary', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16.sp)),
                  SizedBox(height: 16.h),
                  _buildInvoiceRow('Pipe Leakage Repair', '৳300'),
                  SizedBox(height: 8.h),
                  _buildInvoiceRow('Materials (PVC Pipe)', '৳200'),
                  SizedBox(height: 8.h),
                  _buildInvoiceRow('Platform Fee', '৳20'),
                  SizedBox(height: 8.h),
                  _buildInvoiceRow('Discount (Promo)', '-৳50', color: Colors.green),
                  Divider(height: 32.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Total Amount', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16.sp)),
                      Text('৳470', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20.sp, color: Theme.of(context).colorScheme.primary)),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 32.h),
            
            Text('Select Payment Method', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16.sp)),
            SizedBox(height: 16.h),
            
            _buildPaymentOption('Cash', Icons.money, 'Pay technician directly'),
            SizedBox(height: 12.h),
            _buildPaymentOption('bKash', Icons.phone_android, 'Pay online via bKash'),
            SizedBox(height: 12.h),
            _buildPaymentOption('Nagad', Icons.phone_android, 'Pay online via Nagad'),
            SizedBox(height: 12.h),
            _buildPaymentOption('Credit/Debit Card', Icons.credit_card, 'Visa, MasterCard, Amex'),
            
            SizedBox(height: 40.h),
            SizedBox(
              width: double.infinity,
              height: 50.h,
              child: ElevatedButton(
                onPressed: () {
                  Get.snackbar('Processing', 'Processing your payment...', backgroundColor: Colors.blue, colorText: Colors.white);
                  Future.delayed(const Duration(seconds: 2), () {
                    Get.offAll(() => const ReviewScreen());
                  });
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
                ),
                child: Text('Confirm & Pay ৳470', style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInvoiceRow(String title, String amount, {Color color = Colors.black87}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: TextStyle(fontSize: 14.sp, color: Colors.black54)),
        Text(amount, style: TextStyle(fontSize: 14.sp, color: color, fontWeight: FontWeight.w500)),
      ],
    );
  }

  Widget _buildPaymentOption(String title, IconData icon, String subtitle) {
    bool isSelected = selectedMethod == title;
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedMethod = title;
        });
      },
      child: Container(
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: isSelected ? Theme.of(context).colorScheme.primary.withAlpha(25) : Colors.white,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: isSelected ? Theme.of(context).colorScheme.primary : Colors.grey[300]!),
        ),
        child: Row(
          children: [
            Icon(icon, color: isSelected ? Theme.of(context).colorScheme.primary : Colors.grey, size: 28.sp),
            SizedBox(width: 16.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.sp)),
                  SizedBox(height: 4.h),
                  Text(subtitle, style: TextStyle(fontSize: 12.sp, color: Colors.black54)),
                ],
              ),
            ),
            if (isSelected) Icon(Icons.check_circle, color: Theme.of(context).colorScheme.primary, size: 20.sp)
          ],
        ),
      ),
    );
  }
}
