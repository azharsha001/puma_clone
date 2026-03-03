import 'package:flutter/material.dart';
import 'package:mypuma/show/tutorial2.dart';

class Tutorial1 extends StatefulWidget {
  const Tutorial1({super.key});

  @override
  State<Tutorial1> createState() => _Tutorial1State();
}

class _Tutorial1State extends State<Tutorial1> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            height: double.maxFinite,
            width: double.maxFinite,
            child: Image.asset("assets/images/dua3.jpg", fit: BoxFit.cover),
          ),
          Container(
            height: double.maxFinite,
            width: double.maxFinite,
            color: Colors.black.withOpacity(0.4),
          ),
          Positioned(
            left: 20,
            top: 100,

            child: Text(
              "HI THERE,\n"
                  "WELCOME TO THE\n"
                  "PUMA APP.",
              style: TextStyle(
                color: Colors.white,
                fontSize: 35,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Positioned(
            right: 10,
            top: 45,
            child: TextButton(
              style: TextButton.styleFrom(foregroundColor: Colors.white),
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (BuildContext context) {
                  return Tutorial2();
                }));
              },
              child: Text("Next >"),
            ),
          ),
        ],
      ),
    );
  }
}
