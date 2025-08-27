import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int index = 0;

  @override
  Widget build(BuildContext context) {
    Widget body;

    if (index == 0) {
      body = const Center(child: Text('Home Page'));
    } else if (index == 1) {
      body = const Center(child: Text('Notification Page'));
    } else {
      body = const Center(child: Text('Search Page'));
    }

    return Scaffold(
      appBar: AppBar(title: const Text('My App')),
      body: body,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        onTap: (value) {
          setState(() {
            index = value;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications_outlined),
            activeIcon: Icon(Icons.notifications),
            label: "Notification",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            activeIcon: Icon(Icons.search_off_outlined),
            label: "Search",
          ),
        ],
      ),
    );
  }
}
