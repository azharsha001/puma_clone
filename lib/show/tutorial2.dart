import 'package:flutter/material.dart';
import 'package:mypuma/show/cookies.dart';

class Tutorial2 extends StatefulWidget {
  const Tutorial2({super.key});

  @override
  State<Tutorial2> createState() => _Tutorial2State();
}

class _Tutorial2State extends State<Tutorial2> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            height: double.maxFinite,
            width: double.maxFinite,
            child: Image.asset("assets/images/puma.jpg", fit: BoxFit.cover),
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
                "BEFORE JUMPING,\n"
                    "IN, WE'D LOVE TO\n"
                    "SHOW YOU SOME\n"
                    "HIGHLIGHTS.",
              style: TextStyle(
                color: Colors.white,
                fontSize: 35,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          // Positioned(
          //   right: 10,
          //   top: 45,
          //   child: TextButton(
          //     style: TextButton.styleFrom(foregroundColor: Colors.white),
          //     onPressed: () {
          //       Navigator.push(context, MaterialPageRoute(builder: (BuildContext context) {
          //         return Cookies();
          //       }));
          //     },
          //     child: Text("Next >"),
          //   ),
          // ),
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
                onPressed: () {},
                child: Text(
                  "START",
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
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (BuildContext context) {
                    return Cookies();
                  }));
                },
                child: Text(
                  "SKIP",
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
