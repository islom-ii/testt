import 'package:flutter/material.dart';

import 'screens/widgets/feed screen .dart';
import 'screens/widgets/members screen.dart';
import 'screens/widgets/albums_screen.dart';
import 'screens/widgets/tours_screen.dart';
import 'screens/widgets/about_screen.dart';
import 'screens/widgets/bottom_nav.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final screens = [
      const FeedScreen(),
      const MembersScreen(),
      const AlbumsScreen(),
      const ToursScreen(),
      const AboutScreen(),
    ];

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: screens[currentIndex],
        bottomNavigationBar: BottomNav(
          currentIndex: currentIndex,
          onTap: (index) {
            setState(() {
              currentIndex = index;
            });
          },
        ),
      ),
    );
  }
}