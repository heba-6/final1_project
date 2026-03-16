import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Center(
          child: Text(
            "Profile",
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
      body: Column(
        children: [
          Container(
            height: 90,
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: Colors.grey),
            ),
            child: Center(
              child: ListTile(
                  leading: const CircleAvatar(
                    backgroundImage: AssetImage("assets/images/image22.png"),
                    radius: 28,
                  ),
                  title: const Text(
                    "John Doe",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  subtitle: const Text(
                    "(+1) 234 567 890",
                  ),
                  trailing: TextButton(onPressed: () {}, child: Text("Logout"))),
            ),
          ),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: Colors.grey),
            ),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(5, 10, 5, 10),
                  child: ListTile(
                    leading: const CircleAvatar(
                      backgroundColor: Color(0xffFAF9FD),
                      child: Icon(Icons.person,color: Color(0xff54408C),),
                      radius: 20,
                    ),
                    title: const Text(
                      "My Account",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    trailing: Icon(Icons.arrow_forward_ios)),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(5, 10, 5, 10),
                  child: ListTile(
                    leading: const CircleAvatar(
                      backgroundColor: Color(0xffFAF9FD),
                      child: Icon(Icons.location_on,color: Color(0xff54408C),),
                      radius: 20,
                    ),
                    title: const Text(
                      "Address",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    trailing: Icon(Icons.arrow_forward_ios)),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(5, 10, 5, 10),
                  child: ListTile(
                    leading: const CircleAvatar(
                      backgroundImage: AssetImage("assets/icons/icon5.png"),
                      radius: 20,
                    ),
                    title: const Text(
                      "Offers & Promos",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    trailing: Icon(Icons.arrow_forward_ios)),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(5, 10, 5, 10),
                  child: ListTile(
                    leading: const CircleAvatar(
                      backgroundImage: AssetImage("assets/icons/icon6.png"),
                      radius: 20,
                    ),
                    title: const Text(
                      "Your Favorites",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    trailing: Icon(Icons.arrow_forward_ios)),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(5, 10, 5, 10),
                  child: ListTile(
                    leading: const CircleAvatar(
                      backgroundImage: AssetImage("assets/icons/icon7.png"),
                      radius: 20,
                    ),
                    title: const Text(
                      "Order History",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    trailing: Icon(Icons.arrow_forward_ios)),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(5, 10, 5, 10),
                  child: ListTile(
                    leading: const CircleAvatar(
                      backgroundImage: AssetImage("assets/icons/icon8.png"),
                      radius: 20,
                    ),
                    title: const Text(
                      "Help Center",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    trailing: Icon(Icons.arrow_forward_ios)),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
