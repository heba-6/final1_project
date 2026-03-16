import 'package:final1_project/offerscreen.dart';
import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'notification.dart';
import 'homepage.dart';
import 'profile.dart';
import 'cartpage.dart';
import 'categorypage.dart';

class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int index = 0;

  List pages = [
    HomePage(),
    Categorypage(),
    Cartpage(),
    ProfilePage(),
  ];
  List<String> titles = ["Home", "Category", "Cart", "Profile"];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        body: pages[index],
        bottomNavigationBar: BottomNavigationBar(
          backgroundColor: Colors.white,
          currentIndex: index,
          onTap: (i) {
            setState(() {
              index = i;
            });
          },
          selectedItemColor: Color(0xff54408C),
          unselectedItemColor: Colors.grey[500],
          items: [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
            BottomNavigationBarItem(
                icon: Icon(Icons.article), label: "Category"),
            BottomNavigationBarItem(
                icon: Icon(Icons.shopping_cart), label: "Cart"),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
          ],
        ),
      ),
    );
  }
}
