
import 'package:final1_project/offerscreen.dart';
import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'notification.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
          backgroundColor: Colors.white,
          leading: Icon(Icons.search),
          title: Center(
            child: Text(
              "Home",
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
        ),
        
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                OfferSlider(),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Top of Week",
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    TextButton(
                        onPressed: () {},
                        child: const Text("See all",
                            style: TextStyle(color: Color(0xff54408C))))
                  ],
                ),
                const SizedBox(height: 15),
                SizedBox(
                  height: 220,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      BookCard(
                        image: "assets/images/Group1.png",
                        title: "The Kite Runner",
                        price: 14.99,
                      ),
                      BookCard(
                        image: "assets/images/Group2.png",
                        title: "The Subtle Art",
                        price: 20.99,
                      ),
                      BookCard(
                        image: "assets/images/Group3.png",
                        title: "Atomic Habits",
                        price: 14.99,
                      ),
                      BookCard(
                        image: "assets/images/Group1.png",
                        title: "The Kite Runner",
                        price: 14.99,
                      ),
                      BookCard(
                        image: "assets/images/Group2.png",
                        title: "The Subtle Art",
                        price: 20.99,
                      ),
                      BookCard(
                        image: "assets/images/Group3.png",
                        title: "Atomic Habits",
                        price: 14.99,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Best Vendors",
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    TextButton(
                        onPressed: () {},
                        child: const Text("See all",
                            style: TextStyle(color: Color(0xff54408C))))
                  ],
                ),
                const SizedBox(height: 15),
                SizedBox(
                  height: 150,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      Container(
                        height: 85,
                        width: 85,
                        color: Color(0xffFAFAFA),
                        child: Image.asset("assets/icons/icon1.png")),
                      SizedBox(width: 8,),
                      Container(
                        height: 85,
                        width: 85,
                        color: Color(0xffFAFAFA),
                        child: Image.asset("assets/icons/icon2.png",height: 80,width:80 ,)),
                      SizedBox(width: 8,),
                      Container(
                        height: 85,
                        width: 85,
                        color: Color(0xffFAFAFA),
                        child: Image.asset("assets/icons/icon3.png",height: 80,width:80 ,)),
                      SizedBox(width: 8,),
                      Container(
                        height: 85,
                        width: 85,
                        color: Color(0xffFAFAFA),
                        child: Image.asset("assets/icons/icon4.png",height: 80,width:80 ,)),
                      SizedBox(width: 8,),
                      Container(
                        height: 85,
                        width: 85,
                        color: Color(0xffFAFAFA),
                        child: Image.asset("assets/icons/icon1.png",)),
                      SizedBox(width: 8,),
                      Container(
                        height: 85,
                        width: 85,
                        color: Color(0xffFAFAFA),
                        child: Image.asset("assets/icons/icon2.png",height: 80,width:80 ,)),
                      SizedBox(width: 8,),
                      Container(
                        height: 85,
                        width: 85,
                        color: Color(0xffFAFAFA),
                        child: Image.asset("assets/icons/icon3.png",height: 80,width:80 ,)),
                      SizedBox(width: 8,),
                      Container(
                        height: 85,
                        width: 85,
                        color: Color(0xffFAFAFA),
                        child: Image.asset("assets/icons/icon4.png",height: 80,width:80 ,)),
                      SizedBox(width: 8,),
                    ],
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Authors",
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    TextButton(
                        onPressed: () {},
                        child: const Text("See all",
                            style: TextStyle(color: Color(0xff54408C))))
                  ],
                ),
                const SizedBox(height: 15),
                SizedBox(
                  height: 183,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: const [
                      AuthorCard(
                        image: "assets/images/image4.png",
                        name: "John Freeman",
                        job: 'Writer',
                      ),
                      AuthorCard(
                        image: "assets/images/image3.png",
                        name: "Richard Perston",
                        job: 'Writer',
                      ),
                      AuthorCard(
                        image: "assets/images/image2.png",
                        name: "Abraham",
                        job: 'Novelist',
                      ),
                      AuthorCard(
                        image: "assets/images/image4.png",
                        name: "John Freeman",
                        job: 'Writer',
                      ),
                      AuthorCard(
                        image: "assets/images/image3.png",
                        name: "Richard",
                        job: 'Writer',
                      ),
                      AuthorCard(
                        image: "assets/images/image2.png",
                        name: "Abraham",
                        job: 'Novelist',
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class BookCard extends StatefulWidget {
  final String image;
  final String title;
  final double price;

  BookCard({
    super.key,
    required this.image,
    required this.title,
    required this.price,
  });

  @override
  State<BookCard> createState() => _BookCardState();
}

class _BookCardState extends State<BookCard> {
  int count = 1;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          backgroundColor: Colors.white,
          builder: (BuildContext context) {
            return Container(
              height: MediaQuery.of(context).size.height * 0.85,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(50, 15, 20, 15),
                      child: Image.asset(widget.image),
                    ),
                    Text(
                      widget.title,
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
                    ),
                    SizedBox(
                      width: 90,
                      height: 30,
                      child: Image.asset(
                        "assets/images/Group9.png",
                        width: 80,
                      ),
                    ),
                    Text(
                      "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Viverra dignissim ac ac ac. Nibh et sed ac, eget malesuada.",
                      style: TextStyle(color: Colors.grey[500], fontSize: 14),
                    ),
                    SizedBox(
                      height: 7,
                    ),
                    Text(
                      "Review",
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                    ),
                    SizedBox(
                      height: 5,
                    ),
                    Image.asset("assets/images/Auto Layout Horizontal.png"),
                    SizedBox(
                      height: 12,
                    ),
                    Row(
                      children: [
                        CounterWidget(
                          onChanged: (value) {
                            setState(() {
                              count = value;
                            });
                          },
                        ),
                        SizedBox(
                          width: 10,
                        ),
                        Text("\$${(widget.price * count).toStringAsFixed(2)}")
                      ],
                    ),
                    SizedBox(height: 10),
                    Row(
                      children: [
                        MaterialButton(
                          color: Color(0xff54408C),
                          minWidth: 250,
                          height: 50,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(25),
                          ),
                          onPressed: (){
                          Navigator.of(context).pop();
                        },
                        child: Text("Continue shopping", style: TextStyle(color: Colors.white,fontSize: 20, fontWeight: FontWeight.bold),),
                        ),
                        SizedBox(width: 10,),
                        ElevatedButton(
                          onPressed: (){}, 
                          child: Text("View Cart"))
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
      child: Container(
        width: 130,
        margin: const EdgeInsets.only(right: 15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.asset(
                widget.image,
                height: 160,
                width: 130,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              widget.title,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            Text("\$${widget.price}",
                style: const TextStyle(color: Colors.grey))
          ],
        ),
      ),
    );
  }
}

class BookBottomSheetContent {
  const BookBottomSheetContent();
}

class AuthorCard extends StatelessWidget {
  final String image;
  final String name;
  final String job;

  const AuthorCard(
      {super.key, required this.image, required this.name, required this.job});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 50,
            backgroundImage: AssetImage(image),
          ),
          const SizedBox(height: 5),
          Text(
            name,
            style: TextStyle(
                color: Colors.grey[900],
                fontWeight: FontWeight.w500,
                fontSize: 16),
          ),
          const SizedBox(height: 5),
          Text(
            job,
            style: TextStyle(
                color: Colors.grey[500],
                fontWeight: FontWeight.w400,
                fontSize: 14),
          ),
        ],
      ),
    );
  }
}

class CounterWidget extends StatefulWidget {
  final Function(int) onChanged;

  const CounterWidget({super.key, required this.onChanged});

  @override
  State<CounterWidget> createState() => _CounterWidgetState();
}

class _CounterWidgetState extends State<CounterWidget> {
  int count = 1;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 42,
      width: 106,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: Colors.grey[100],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 15,
            backgroundColor: Colors.grey[300],
            child: IconButton(
              icon: Icon(Icons.remove, size: 14),
              onPressed: () {
                if (count > 1) {
                  setState(() {
                    count--;
                  });
                  widget.onChanged(count);
                }
              },
            ),
          ),
          SizedBox(width: 10),
          Text(
            "$count",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(width: 10),
          CircleAvatar(
            radius: 15,
            backgroundColor: Color(0xff54408C),
            child: IconButton(
              icon: Icon(Icons.add, color: Colors.white, size: 14),
              onPressed: () {
                setState(() {
                  count++;
                });
                widget.onChanged(count);
              },
            ),
          ),
        ],
      ),
    );
  }
}
