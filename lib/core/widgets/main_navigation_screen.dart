import 'package:chef_ai/features/ai_kitchen/screens/ai_screen.dart';
import 'package:flutter/material.dart';

import 'package:chef_ai/core/theme/app_context.dart';
import 'package:chef_ai/core/widgets/bottom_nav_bar.dart';
import 'package:chef_ai/features/explore/screens/explore_screen.dart';
import 'package:chef_ai/features/home/screens/home_screen.dart';
import 'package:chef_ai/features/profile/screens/profile_screen.dart';
import 'package:chef_ai/features/saved/screens/saved_screen.dart';

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    HomeScreen(),
    ExploreScreen(),
    AiKitchenScreen(),
    SavedScreen(),
    ProfileScreen(),
  ];

  void _onTabTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.background,
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavBar(
        currentIndex: _currentIndex,
        onTap: _onTabTapped,
      ),
    );
  }
}
