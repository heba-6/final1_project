import 'package:flutter/material.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        centerTitle: true,
        title: const Text(
          "Notification",
          style: TextStyle(color: Colors.black),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            const Text(
              "Current",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            NotificationItem(
              image: "assets/images/book1.png",
              title: "Carrie Fisher",
              status: "On the way",
              color: Colors.blue,
              items: "1 items",
            ),
            const SizedBox(height: 20),
            const Text(
              "October 2021",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            NotificationItem(
              image: "assets/images/book2.png",
              title: "The Da Vinci Code",
              status: "Delivered",
              color: Colors.green,
              items: "1 items",
            ),
            NotificationItem(
              image: "assets/images/book3.png",
              title: "Carrie Fisher",
              status: "Delivered",
              color: Colors.green,
              items: "5 items",
            ),
            NotificationItem(
              image: "assets/images/book4.png",
              title: "The Waiting",
              status: "Cancelled",
              color: Colors.red,
              items: "2 items",
            ),
          ],
        ),
      ),
    );
  }
}

class NotificationItem extends StatelessWidget {
  final String image;
  final String title;
  final String status;
  final Color color;
  final String items;

  const NotificationItem({
    super.key,
    required this.image,
    required this.title,
    required this.status,
    required this.color,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
          color: Color(0xffFFFFFF),
          borderRadius: BorderRadius.circular(7),
          border: Border.all(color: Color(0xffE8E8E8))),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset(
              image,
              height: 50,
              width: 50,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  Text(
                    status,
                    style: TextStyle(
                      color: color,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    "• $items",
                    style: const TextStyle(color: Colors.grey),
                  )
                ],
              )
            ],
          )
        ],
      ),
    );
  }
}
