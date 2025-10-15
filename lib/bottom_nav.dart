import 'package:flutter/material.dart';
import 'create_soop_screen.dart';
import 'nearby_plays_screen.dart';
import 'soop_story_screen.dart';

class BottomNavBar extends StatefulWidget {
  const BottomNavBar({super.key});

  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
     NearbyPlaysScreen(),
    CreateSoopScreen(),
    const SoopStoryScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (i) => setState(() => _currentIndex = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.explore), label: 'Nearby Plays'),
          NavigationDestination(icon: Icon(Icons.add_circle_outline), label: 'Create Soop'),
          NavigationDestination(icon: Icon(Icons.person), label: 'Soop Story'),
        ],
      ),
    );
  }
}
