import 'package:flutter/material.dart';
import 'package:mypuma/show/tutorial1.dart';

class Selectcountry extends StatefulWidget {
  const Selectcountry({super.key});

  @override
  State<Selectcountry> createState() => _SelectcountryState();
}

class _SelectcountryState extends State<Selectcountry> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xFF1B1B1F), // Dark purple-black (top)
                  Color(0xFF3B1E2E), // Deep maroon
                  Color(0xFF6A2E2E), // Warm brownish-red
                  Color(0xFFB44A52), // Muted pinkish red
                  Color(0xFFD27E68), // Warm orange-pink (bottom)
                ],
              ),
            ),
          ),
          Positioned(
            left: 20,
            bottom: 300,
            child: Container(
              width: 50,
              height: 50,
              child: Image.asset("assets/images/logo.png"),
            ),
          ),
          Positioned(
            left: 20,
            bottom: 260,
            child: Text(
              "WHERE DO YOU WANT TO SHOP?",
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Positioned(
            left: 20,
            bottom: 200,
            child: CircleAvatar(radius: 15, backgroundImage: AssetImage("assets/images/ind.png")),
          ),
          Positioned(
            left: 60,
            bottom: 200,
            child: Text(
              "INDIA",
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 100,
            child: Padding(
              padding: const EdgeInsets.all(15.0),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.zero,
                  ),
                ),
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (BuildContext context) {
                    return Tutorial1();
                  }));
                },
                child: Text(
                  "CONFIRM",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 50,
            child: Padding(
              padding: const EdgeInsets.all(15.0),
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.zero,
                  ),
                  side: BorderSide(color: Colors.white,width: 2)
                ),
                onPressed: () {},
                child: Text(
                  "CHANGE LOCATION",
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
