
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../widgets/custom_info.dart' as notif;

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() =>
      _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  final List<Map<String, String>> posts = const [
    {
      'name': 'Francis Ivan Martirez',
      'post': 'Hello this is my Laboratory Activity 1A',
      'date': 'November 23, 2026',
    },
    {
      'name': 'Francis Ivan Martirez',
      'post': 'Congrats Tenz!',
      'date': 'November 22, 2026',
    },
    {
      'name': 'Maria Santos',
      'post': 'Enjoying my day with friends!',
      'date': 'November 21, 2026',
    },
    {
      'name': 'John Reyes',
      'post': 'Keep learning and keep growing.',
      'date': 'November 20, 2026',
    },
    {
      'name': 'Angela Cruz',
      'post': 'Beautiful day for a new adventure!',
      'date': 'November 19, 2026',
    },
    {
      'name': 'Francis Ivan Martirez',
      'post': 'Working on my Flutter mobile application.',
      'date': 'November 18, 2026',
    },
    {
      'name': 'Mark Garcia',
      'post': 'Coding is challenging but fun!',
      'date': 'November 17, 2026',
    },
    {
      'name': 'Sofia Lopez',
      'post': 'Always make time for the things you love.',
      'date': 'November 16, 2026',
    },
    {
      'name': 'Daniel Flores',
      'post': 'Another day, another opportunity to learn.',
      'date': 'November 15, 2026',
    },
    {
      'name': 'Francis Ivan Martirez',
      'post': 'Successfully completed another coding task!',
      'date': 'November 14, 2026',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: ScreenUtil().screenWidth,
      child: ListView(
        children: List.generate(20, (index) {
          final post = posts[index % posts.length];

          return Column(
            children: [
              notif.CustomInformation(
                name: post['name']!,
                post: post['post']!,
                description: 'Posted: ${post['date']}',
                imageUrl:
                    post['name'] == 'Francis Ivan Martirez'
                        ? 'assets/images/Pogi.jpg'
                        : 'assets/images/Profile.jpg',
              ),
              const Divider(),
            ],
          );
        }),
      ),
    );
  }
}
