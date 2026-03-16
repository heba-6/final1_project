import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'login.dart';

class DataModel {
  final String image;
  final String title;
  final String description;
  final String buttonText;

  DataModel({
    required this.image,
    required this.title,
    required this.description,
    required this.buttonText,
  });
}

class Onboarding extends StatefulWidget {
  const Onboarding({super.key});

  @override
  State<Onboarding> createState() => _OnboardingState();
}

class _OnboardingState extends State<Onboarding> {
  List<DataModel> data = [
    DataModel(
      image: 'assets/images/onboarding1.png',
      title: 'Now reading books will be easier',
      description:
          ' Discover new worlds, join a vibrant reading community. Start your reading adventure effortlessly with us.',
      buttonText: 'continue',
    ),
    DataModel(
      image: 'assets/images/onboarding2.png',
      title: 'Your Bookish Soulmate Awaits',
      description:
          'Let us be your guide to the perfect read. Discover books tailored to your tastes for a truly rewarding experience.',
      buttonText: 'continue',
    ),
    DataModel(
      image: 'assets/images/onboarding3.png',
      title: 'Start Your Adventure',
      description:
          'Ready to embark on a quest for inspiration and knowledge? Your adventure begins now. Let'
          's go!',
      buttonText: 'Get Started',
    ),
  ];
  int currentIndex = 0;
  PageController _controller=PageController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffFFFFFF),
      appBar: AppBar(
        backgroundColor: Color(0xffFFFFFF),
        leading:  TextButton(
                    
                    onPressed: (){
                      Navigator.of(context).pushReplacement(
                        MaterialPageRoute(builder: (context) => LoginScreen())
                       );
                    },
                    child: Text("Skip",
                    style: TextStyle(
                      color: Color(0xff54408C),
                      fontSize: 14,
                      fontWeight: FontWeight.w500
                    
                    
                    
                    ),
                    ),
                  ),
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(left: 30),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            minimumSize: Size(double.infinity, 56),
            backgroundColor: Color(0xff54408C),
          ),
          onPressed: (){
            if(currentIndex < data.length-1 ){
              _controller.nextPage(
              duration: Duration(milliseconds: 300),
              curve: Curves.easeIn
              );
            }else{
              Navigator.of(context).pushReplacement(
                MaterialPageRoute(builder: (context) => LoginScreen())
              );
            }
          },
          child: Text(
            currentIndex !=2 ?  "Continue" : "Get Started",
            style: TextStyle(
              color: Colors.white, 
              fontWeight:FontWeight.bold, 
              fontSize: 16 ),) ),
      ),
      body: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        
        SizedBox(height: 20),
        SizedBox(
          height: 520,
          child: PageView.builder(
            controller: _controller,
            onPageChanged: (value) {
              setState(() {
                currentIndex = value;
              });
            },
            itemCount: data.length,
            itemBuilder: (context, index) {
              final item = data[index];
              return Column(
                children: [
                  
                  Image.asset(item.image),
                  SizedBox(height: 20),
                  SizedBox(
                    width: 262,
                    child: Text(
                      data[currentIndex].title,
                      style:
                          TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  SizedBox(height: 20),
                  SizedBox(
                    width: 300,
                    child: Text(
                      data[currentIndex].description,
                      style: TextStyle(fontSize: 16, color: Colors.grey),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  SizedBox(height: 20),
                ],
              );
            },
          ),
        ),
        DotsIndicator(
          dotsCount: data.length,
          position: currentIndex.toDouble(),
        ),
      ],
    ));
  }
}