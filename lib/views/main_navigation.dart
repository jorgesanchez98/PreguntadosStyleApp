// lib/views/main_navigation.dart
import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'rankings_page.dart';
import 'profile_page.dart';
import 'study_page.dart';
import 'flashcard_screen.dart';
import 'study_screen.dart';

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    HomePage(),      // JUGAR
    RankingsPage(),   // Rankings
    ProfilePage(),    // Tu Perfil
    StudyScreen(),      // Estudiar
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (i) => setState(() => _currentIndex = i),

        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF5170FD),
        unselectedItemColor: Colors.grey,

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.play_circle_fill),
            label: "JUGAR",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.leaderboard),
            label: "Rankings",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Tu Perfil",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.menu_book),
            label: "Estudiar",
          ),
        ],
      ),
    );
  }
}
