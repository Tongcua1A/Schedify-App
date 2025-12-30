import 'package:flutter/material.dart';

// ✅ Make sure these file paths EXIST
import 'task_screen.dart';
import 'calendar_screen.dart';
import 'profile_screen.dart';
import 'home_screen.dart'; // Menu screen

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 1; // Tasks is default

  late final List<Widget> _screens;

  @override
  void initState() {
    super.initState();

    // ❗ DO NOT use const if your screens don't have const constructors
    _screens = [
      HomeScreen(),     // Menu
      TaskScreen(),     // Tasks
      CalendarScreen(), // Calendar
      ProfileScreen(),  // Profile
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],

      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _currentIndex,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.menu),
            label: 'Menu',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.task),
            label: 'Tasks',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_month),
            label: 'Calendar',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
