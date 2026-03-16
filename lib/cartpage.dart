import 'package:final1_project/notification.dart';
import 'package:flutter/material.dart';

class Cartpage extends StatefulWidget {
  const Cartpage({super.key});

  @override
  State<Cartpage> createState() => _CartpageState();
}

class _CartpageState extends State<Cartpage> {
  double total = 0;

  List<int> counts = [1, 1];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: Icon(
          Icons.search,
          color: Colors.white,
        ),
        title: Center(
          child: Text(
            "My Cart",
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
      body: SizedBox(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: BookCard(
                image: "assets/images/book6.png",
                title: "where are you          ",
                price: 27.12,
                count: counts[0],
                onCountChanged: (value) {
                  setState(() {
                    counts[0] = value;
                  });
                },
                onTotalChanged: (value) {
                  setState(() {
                    total += value;
                  });
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: BookCard(
                image: "assets/images/book4.png",
                title: "Regular Fit Slogan   ",
                price: 20.99,
                count: counts[1],
                onCountChanged: (value) {
                  setState(() {
                    counts[1] = value;
                  });
                },
                onTotalChanged: (value) {
                  setState(() {
                    total += value;
                  });
                },
              ),
            ),
            SizedBox(
              height: 20,
            ),
            Padding(
              padding: const EdgeInsets.all(15),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Sub-total",
                        style:
                            TextStyle(fontSize: 16, color: Color(0xff808080)),
                      ),
                      Text("\$${total.toStringAsFixed(2)}")
                    ],
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "VAT (%)",
                        style:
                            TextStyle(fontSize: 16, color: Color(0xff808080)),
                      ),
                      Text("\$0.00")
                    ],
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Shipping fee",
                        style:
                            TextStyle(fontSize: 16, color: Color(0xff808080)),
                      ),
                      Text("\$30.00")
                    ],
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Divider(color: Color(0xffE8E8E8), thickness: 1),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Total",
                        style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                      ),
                      Text("\$${(total + 30).toStringAsFixed(2)}")
                    ],
                  ),
                  SizedBox(height:30,),
                  MaterialButton(
                    height: 50,
                    color: Colors.black,
                    shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                    ),
                    onPressed: () {},
                    child: Center(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            "Go To Checkout",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16),
                          ),
                          SizedBox(width: 10,),
                          Icon(Icons.arrow_forward,color: Colors.white,)
                        ],
                      ),
                    ),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

class BookCard extends StatefulWidget {
  final String image;
  final String title;
  final double price;
  final int count;
  final Function(int) onCountChanged;
  final Function(double) onTotalChanged;

  BookCard({
    super.key,
    required this.image,
    required this.title,
    required this.price,
    required this.count,
    required this.onCountChanged,
    required this.onTotalChanged,
  });

  @override
  State<BookCard> createState() => _BookCardState();
}

class _BookCardState extends State<BookCard> {
  int count = 1;
  double total = 0;
  @override
  void initState() {
    super.initState();
    total = widget.price * count;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      widget.onTotalChanged(total);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 110,
      decoration: BoxDecoration(
          border: Border.all(color: Colors.grey),
          borderRadius: BorderRadius.circular(10)),
      margin: const EdgeInsets.only(right: 15),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.asset(
                widget.image,
                height: 80,
                width: 80,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.title,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 35),
                Text("\$${widget.price}",
                    style: const TextStyle(color: Colors.grey))
              ],
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Icon(
                  Icons.delete,
                  color: Colors.red,
                ),
                CounterWidget(
                  onChanged: (value) {
                    double oldTotal = total;

                    setState(() {
                      count = value;
                      total = widget.price * count;
                    });

                    double difference = total - oldTotal;
                    widget.onTotalChanged(difference);
                  },
                )
              ],
            )
          ],
        ),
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
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 15,
            backgroundColor: Colors.grey[50],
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
            backgroundColor: Colors.grey[50],
            child: IconButton(
              icon: Icon(Icons.add, size: 14),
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
