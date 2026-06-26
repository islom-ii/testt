import 'package:flutter/material.dart';

class BottomNav extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const BottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: onTap,
      type: BottomNavigationBarType.fixed,
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: 'Лента',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.people),
          label: 'Участницы',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.photo_album),
          label: 'Альбомы',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.event),
          label: 'Туры',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.info),
          label: 'О группе',
        ),
      ],
    );
  }
}