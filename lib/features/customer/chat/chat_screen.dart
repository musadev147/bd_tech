import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Dummy messages
    final messages = [
      {'isMe': false, 'text': 'Hello! I accepted your AC Repair request. I am 1.2km away.', 'time': '10:30 AM'},
      {'isMe': true, 'text': 'Great! How long will it take you to reach here?', 'time': '10:32 AM'},
      {'isMe': false, 'text': 'I should be there in about 15 minutes. Please make sure the AC remote is handy.', 'time': '10:33 AM'},
      {'isMe': true, 'text': 'Okay, I will keep it ready. See you soon.', 'time': '10:35 AM'},
    ];

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        iconTheme: const IconThemeData(color: Colors.black),
        title: Row(
          children: [
            CircleAvatar(
              radius: 16.r,
              backgroundColor: Colors.blue.withAlpha(25),
              child: Icon(Icons.person, size: 20.sp, color: Colors.blue),
            ),
            SizedBox(width: 12.w),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Karim Ali', style: TextStyle(color: Colors.black, fontSize: 16.sp, fontWeight: FontWeight.bold)),
                Text('Active now', style: TextStyle(color: Colors.green, fontSize: 12.sp)),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(icon: Icon(Icons.call, color: Theme.of(context).colorScheme.primary), onPressed: () {}),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.all(16.w),
              itemCount: messages.length,
              itemBuilder: (context, index) {
                final msg = messages[index];
                final isMe = msg['isMe'] as bool;
                return Align(
                  alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    margin: EdgeInsets.only(bottom: 12.h),
                    padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                    constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.75),
                    decoration: BoxDecoration(
                      color: isMe ? Theme.of(context).colorScheme.primary : Colors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(16.r),
                        topRight: Radius.circular(16.r),
                        bottomLeft: isMe ? Radius.circular(16.r) : Radius.circular(4.r),
                        bottomRight: isMe ? Radius.circular(4.r) : Radius.circular(16.r),
                      ),
                      boxShadow: [
                        if (!isMe) BoxShadow(color: Colors.grey.withAlpha(20), blurRadius: 4.r, offset: Offset(0, 2.h))
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
                      children: [
                        Text(msg['text'] as String, style: TextStyle(color: isMe ? Colors.white : Colors.black87, fontSize: 14.sp)),
                        SizedBox(height: 4.h),
                        Text(msg['time'] as String, style: TextStyle(color: isMe ? Colors.white70 : Colors.grey, fontSize: 10.sp)),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [BoxShadow(color: Colors.grey.withAlpha(20), blurRadius: 10.r, offset: Offset(0, -2.h))],
            ),
            child: SafeArea(
              child: Row(
                children: [
                  Icon(Icons.attach_file, color: Colors.grey, size: 24.sp),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      decoration: BoxDecoration(
                        color: Colors.grey[100],
                        borderRadius: BorderRadius.circular(24.r),
                      ),
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: 'Type a message...',
                          hintStyle: TextStyle(color: Colors.grey, fontSize: 14.sp),
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  CircleAvatar(
                    radius: 20.r,
                    backgroundColor: Theme.of(context).colorScheme.primary,
                    child: Icon(Icons.send, color: Colors.white, size: 20.sp),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
