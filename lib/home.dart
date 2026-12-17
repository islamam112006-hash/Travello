import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: const Column(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        selectedIconTheme: const IconThemeData(size: 24),
        unselectedIconTheme: const IconThemeData(size: 24),
        selectedFontSize: 14,
        selectedItemColor: const Color(0xffFF3951),
        unselectedFontSize: 14,
        unselectedItemColor: const Color(0xff8A8A8A),
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(
            icon: Image.asset(
              'assets/icons/home_icon.png',
              color: const Color(0xff8A8A8A),
            ),
            activeIcon: Image.asset(
              'assets/icons/home_icon.png',
              color: const Color(0xffFF3951),
            ),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Image.asset(
              'assets/icons/cart_icon.png',
              color: const Color(0xff8A8A8A),
            ),
            activeIcon: Image.asset(
              'assets/icons/cart_icon.png',
              color: const Color(0xffFF3951),
            ),
            label: 'Cart',
          ),
          BottomNavigationBarItem(
            icon: Image.asset(
              'assets/icons/favorite_icon.png',
              color: const Color(0xff8A8A8A),
            ),
            activeIcon: Image.asset(
              'assets/icons/favorite_icon.png',
              color: const Color(0xffFF3951),
            ),
            label: 'Favorite',
          ),
          BottomNavigationBarItem(
            icon: Image.asset(
              'assets/icons/profile_icon.png',
              color: const Color(0xff8A8A8A),
            ),
            activeIcon: Image.asset(
              'assets/icons/profile_icon.png',
              color: const Color(0xffFF3951),
            ),
            label: 'Account',
          ),
        ],
      ),
    );
  }
}
