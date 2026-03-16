import 'package:final1_project/notification.dart';
import 'package:flutter/material.dart';
import 'tabbarview.dart';

class Categorypage extends StatelessWidget {
  const Categorypage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 5,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
      
            backgroundColor: Colors.white,
            leading: Icon(Icons.search),
            title: Center(
              child: Text(
                "Category",
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            actions: [
              Padding(
                  padding: const EdgeInsets.only(right: 15),
                  child: IconButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const NotificationScreen()),
                        );
                      },
                      icon: const Icon(Icons.notifications_outlined)))
            ],
            bottom: TabBar(
              isScrollable: true,
      
              labelColor: Colors.grey[800],
              unselectedLabelColor: Colors.grey[400],
              labelStyle: TextStyle(fontSize: 18),
              indicatorColor: Colors.black,
              dividerColor: Colors.white,
              tabs: [
                Tab(
                  text: "All",
                ),
                Tab(
                  text: "Novels" ,
                  
                ),
                Tab(
                  text: "Self Love",
                ),
                Tab(
                  text: "Science",
                ),
                Tab(
                  text: "Romantic",
                ),
                
              ],
              
            ),
            
          ),
        body: TabBarView(
          children: [
            Tabbarview(),
            Tabbarview(),
            Tabbarview(),
            Tabbarview(),
            Tabbarview(),
          ]
        
        ),
      ),
    );
  }
}
