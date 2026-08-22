import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'home_screen.dart';
import '../profile/customer_profile_screen.dart';
import '../chat/chat_screen.dart';

class BookingsScreen extends StatelessWidget {
  const BookingsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final bookings = [
      {'title': 'AC Servicing', 'date': '12 Aug 2026', 'status': 'Completed', 'price': '৳1200'},
      {'title': 'Pipe Leakage Repair', 'date': '20 Aug 2026', 'status': 'Completed', 'price': '৳500'},
      {'title': 'TV Wall Mount Installation', 'date': '25 Aug 2026', 'status': 'Upcoming', 'price': '৳800'},
    ];
    return Scaffold(
      appBar: AppBar(title: Text('Booking History', style: TextStyle(color: Colors.black, fontSize: 18.sp)), backgroundColor: Colors.white, elevation: 1),
      body: ListView.builder(
        padding: EdgeInsets.all(16.w),
        itemCount: bookings.length,
        itemBuilder: (context, index) {
          final b = bookings[index];
          final isCompleted = b['status'] == 'Completed';
          return Card(
            margin: EdgeInsets.only(bottom: 12.h),
            color: Colors.white,
            elevation: 2,
            child: ListTile(
              contentPadding: EdgeInsets.all(16.w),
              title: Text(b['title']!, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16.sp)),
              subtitle: Text('${b['date']} • ${b['price']}', style: TextStyle(fontSize: 14.sp)),
              trailing: Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                decoration: BoxDecoration(color: isCompleted ? Colors.green.withAlpha(25) : Colors.orange.withAlpha(25), borderRadius: BorderRadius.circular(12.r)),
                child: Text(b['status']!, style: TextStyle(color: isCompleted ? Colors.green : Colors.orange, fontWeight: FontWeight.bold, fontSize: 12.sp)),
              ),
            ),
          );
        },
      ),
    );
  }
}

class ChatListScreen extends StatelessWidget {
  const ChatListScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final chats = [
      {'name': 'Karim Ali', 'msg': 'I should be there in about 15 mins.', 'time': '10:33 AM', 'unread': 2},
      {'name': 'Rahim Uddin', 'msg': 'Thanks for the payment.', 'time': 'Yesterday', 'unread': 0},
    ];
    return Scaffold(
      appBar: AppBar(title: Text('Messages', style: TextStyle(color: Colors.black, fontSize: 18.sp)), backgroundColor: Colors.white, elevation: 1),
      body: ListView.separated(
        itemCount: chats.length,
        separatorBuilder: (context, index) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final chat = chats[index];
          final unread = chat['unread'] as int;
          return ListTile(
            contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
            leading: CircleAvatar(radius: 24.r, backgroundColor: Colors.blue.withAlpha(25), child: Icon(Icons.person, color: Colors.blue, size: 24.sp)),
            title: Text(chat['name'] as String, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16.sp)),
            subtitle: Text(chat['msg'] as String, style: TextStyle(fontSize: 14.sp, color: unread > 0 ? Colors.black87 : Colors.grey), maxLines: 1),
            trailing: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(chat['time'] as String, style: TextStyle(fontSize: 12.sp, color: unread > 0 ? Theme.of(context).colorScheme.primary : Colors.grey)),
                if (unread > 0) ...[
                  SizedBox(height: 4.h),
                  CircleAvatar(radius: 10.r, backgroundColor: Theme.of(context).colorScheme.primary, child: Text(unread.toString(), style: TextStyle(color: Colors.white, fontSize: 10.sp))),
                ]
              ],
            ),
            onTap: () => Get.to(() => const ChatScreen()),
          );
        },
      ),
    );
  }
}

class MainLayoutController extends GetxController {
  var currentIndex = 0.obs;

  void changePage(int index) {
    currentIndex.value = index;
  }
}

class MainLayout extends StatelessWidget {
  const MainLayout({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(MainLayoutController());

    final List<Widget> pages = [
      const HomeScreen(),
      const BookingsScreen(),
      const ChatListScreen(),
      const CustomerProfileScreen(),
    ];

    return Obx(() => Scaffold(
          body: pages[controller.currentIndex.value],
          bottomNavigationBar: BottomNavigationBar(
            type: BottomNavigationBarType.fixed,
            selectedItemColor: Theme.of(context).colorScheme.primary,
            unselectedItemColor: Colors.grey,
            currentIndex: controller.currentIndex.value,
            onTap: controller.changePage,
            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
              BottomNavigationBarItem(icon: Icon(Icons.list_alt), label: 'Bookings'),
              BottomNavigationBarItem(icon: Icon(Icons.chat_bubble_outline), label: 'Chat'),
              BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
            ],
          ),
        ));
  }
}
