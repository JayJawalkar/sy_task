import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:sy_task/feature/favourites/views/favourites_screen.dart';
import 'package:sy_task/feature/home/views/home_page.dart';
import 'package:sy_task/feature/message/views/messages_screen.dart';
import 'package:sy_task/feature/profile/views/profile_screen.dart';
import 'package:sy_task/feature/trips/views/trips_screen.dart';

class HomeScreenNavigation extends StatefulWidget {
  const HomeScreenNavigation({super.key});

  @override
  State<HomeScreenNavigation> createState() => _HomeScreenNavigationState();
}

class _HomeScreenNavigationState extends State<HomeScreenNavigation> {
  int _selectedIndex = 0;

  // Store your pages in a list
  final List<Widget> _pages = const [
    HomePage(),
    FavouritesScreen(),
    TripsScreen(),
    MessagesScreen(),
    ProfileScreen(),
  ];

  void _onItemTapped(int index) {
    try {
      setState(() {
        _selectedIndex = index;
      });
    } catch (e, stacktrace) {
      debugPrint('Error while changing tab: $e');
      debugPrint(stacktrace.toString());
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Something went wrong while switching tab."),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: IndexedStack(
          // keeps state of all pages
          index: _selectedIndex,
          children: _pages,
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.search, size: 28),
            label: 'Explore',
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.heart),
            label: 'Wishlist',
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.drop_triangle),
            label: 'Trips',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.message_outlined),
            label: 'Messages',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_2_outlined),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
