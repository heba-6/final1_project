import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';

class OfferSlider extends StatefulWidget {
  const OfferSlider({super.key});

  @override
  State<OfferSlider> createState() => _OfferSliderState();
}

class _OfferSliderState extends State<OfferSlider> {
  int currentPage = 0;
  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> offers = [
      {"color": Colors.grey[300]},
      {"color": Colors.blueGrey},
      {"color": Colors.brown[300]},
    ];

    return Column(
      children: [
        CarouselSlider(
          options: CarouselOptions(
            height: 162,
            autoPlay: true,
            autoPlayInterval: Duration(seconds: 3),
            enlargeCenterPage: true,
            viewportFraction: 0.9,
            onPageChanged: (index, reason) {
              setState(() {
                currentPage = index;
              });
            },
          ),
          items: offers.map((offer) {
            return Container(
              margin: EdgeInsets.symmetric(horizontal: 5),
              padding: EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: offer["color"],
                borderRadius: BorderRadius.circular(15),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Special Offer",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        "Discount 25%",
                        style: TextStyle(color: Colors.grey[700]),
                      ),
                      SizedBox(height: 10),
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xff54408C),
                        ),
                        child: Text(
                          "Order Now",
                          style: TextStyle(
                              color: Colors.white, fontWeight: FontWeight.bold),
                        ),
                      )
                    ],
                  ),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.asset(
                      "assets/images/image7.png",
                      width: 150,
                      height: 150,
                      fit: BoxFit.cover,
                    ),
                  )
                ],
              ),
            );
          }).toList(),
        ),
        SizedBox(height: 10),
        DotsIndicator(
          dotsCount: offers.length,
          position: currentPage.toDouble(),
          decorator: DotsDecorator(
            activeColor: Color(0xff54408C),
          ),
        ),
      ],
    );
  }
}
