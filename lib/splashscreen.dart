import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'onboarding.dart';

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    
    Future.delayed(Duration(seconds: 3), () {
      
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => Onboarding()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color( 0xff54408C),
      body: Center(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            FadeInLeft(child: Image.asset('assets/images/logo1.png')),
            SizedBox(width: 20), 
            FadeInRight(child: Image.asset('assets/images/logo2.png')),  
          ],
        ),
      ),
    );
  }
}