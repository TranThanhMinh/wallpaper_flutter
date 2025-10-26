import 'dart:async';

import 'package:flutter/material.dart';

import '../main/main_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  // @override
  // Widget build(BuildContext context) {

  // }

  @override
  State<StatefulWidget> createState() {
    return SplashScreenState();
  }
}

class SplashScreenState extends State<SplashScreen> {
 int _seconds = 5;
  Timer? _timer;
  @override
  void initState() {
    super.initState();
    _startCountdown();
    
  }
  void _startCountdown() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_seconds == 0) {
        timer.cancel();
        Navigator.push(context, 
        MaterialPageRoute(builder: (context)=>MainScreen()));
      } else {
        setState(() {
          _seconds--;
        });
      }
    });
  }

    @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return SafeArea(child:   
      Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/images/ic_app.png',
              width: 100.0,
              height: 100.0,
              fit: BoxFit.fill,
            ),
            SizedBox(height: 10),
            SizedBox(
              width: 100,
              child: LinearProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(Colors.purple),
                backgroundColor: Colors.grey.shade300,
              ),
            ),
          ],
        ),
      ),
    ));
    

  }
}
