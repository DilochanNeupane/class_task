import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:task_1/dashboard_screen.dart';
import 'package:task_1/login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});



  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();
    navigate();
  }
  Future<void> navigate() async{
    await Future.delayed(const Duration(seconds: 3));
    if (!mounted) return;
    User? user;
    try {
      if (Firebase.apps.isNotEmpty) {
        user = FirebaseAuth.instance.currentUser;
      }
    } catch (_) {}
    final targetScreen = user != null ? const DashboardScreen() : const login_screen();
    final nav = Navigator.of(context);
    nav.pushReplacement(
      MaterialPageRoute(builder: (context) => targetScreen),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        width: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset("assets/images/488785344_1244924263709565_7727326817314517359_n.jpg" , height: 80, width: 80,),
            const SizedBox(height: 100,),
            const SpinKitCircle(
          color: Colors.amber,
          size: 50.0,
         )


          ],
        ),
      ),
    );

  }
}
