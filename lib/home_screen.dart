import 'package:blog_app/habit.dart';
import 'package:blog_app/overview.dart';
import 'package:blog_app/progress_screen.dart';
import 'package:flutter/material.dart';
import 'colours.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int screenIndex = 0;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: IndexedStack(
          index: screenIndex,
          children: const [Overview(), ProgressScreen(), Habit()],
        ),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: screenIndex,
          onTap: (index) {
            setState(() {
              screenIndex = index;
            });
          },
          backgroundColor: AppColors.card,
          selectedItemColor: AppColors.primaryPurple,
          unselectedItemColor: AppColors.grey,
          type: BottomNavigationBarType.fixed,
          showUnselectedLabels: true,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(
              icon: Icon(Icons.bar_chart),
              label: 'Stats',
            ),
            BottomNavigationBarItem(icon: Icon(Icons.add_task), label: 'Add'),
          ],
        ),
      ),
    );
  }
}
