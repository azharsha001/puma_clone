import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:mypuma/show/selectCountry.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 9), () {
      if (mounted) {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const Selectcountry()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Container(
          width: double.maxFinite,
          height: double.maxFinite,
          child: Lottie.asset("assets/json/animation.json", fit: BoxFit.fitWidth),
        ),
      ),
    );
  }
}
