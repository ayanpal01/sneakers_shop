import 'package:flutter/material.dart';
import 'package:sneakers_shop/components/bottom_nav_bar.dart';
import 'package:sneakers_shop/pages/cart_page.dart';
import 'package:sneakers_shop/pages/like_page.dart';
import 'package:sneakers_shop/pages/profile_page.dart';
import 'package:sneakers_shop/pages/shop_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  final List<Widget> _pages = <Widget>[ShopPage(), CartPage(), ProfilePage()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      bottomNavigationBar: BottomNavBar(
        onTabChange: (value) => _onItemTapped(value),
      ),
      drawer: Drawer(
        backgroundColor: Colors.black,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              children: [
                DrawerHeader(
                  child: Image.asset(
                    'lib/images/Nike-Logo.png',
                    color: Colors.white,
                    width: 150,
                    height: 150,
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25.0),
                  child: ListTile(
                    leading: Icon(Icons.home, color: Colors.white),
                    title: Text('Home', style: TextStyle(color: Colors.white)),
                    onTap: () {},
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25.0),
                  child: ListTile(
                    leading: Icon(Icons.info_outlined, color: Colors.white),
                    title: Text('About', style: TextStyle(color: Colors.white)),
                    onTap: () {},
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(
                bottom: 20.0,
                left: 25.0,
                right: 25.0,
              ),
              child: ListTile(
                leading: Icon(Icons.login_outlined, color: Colors.white),
                title: Text('Logout', style: TextStyle(color: Colors.white)),
                onTap: () {},
              ),
            ),
          ],
        ),
      ),
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0),
      body: _pages[_selectedIndex],
    );
  }
}
