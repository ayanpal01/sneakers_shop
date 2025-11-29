import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';

class BottomNavBar extends StatelessWidget {
  final void Function(int)? onTabChange;

  const BottomNavBar({super.key, this.onTabChange});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      child: GNav(
        gap: 8,
        activeColor: Colors.white,
        iconSize: 24,
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        duration: Duration(milliseconds: 400),
        mainAxisAlignment: MainAxisAlignment.center,
        tabBackgroundColor: Colors.black,
        color: Colors.grey,
        onTabChange: (value) => onTabChange!(value),
        tabs: [
          GButton(icon: Icons.home, text: 'Home'),
          GButton(icon: Icons.shopping_cart, text: 'Cart'),
          GButton(icon: Icons.person, text: 'Profile'),
        ],
      ),
    );
  }
}
