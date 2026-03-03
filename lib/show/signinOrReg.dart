import 'package:flutter/material.dart';
import 'package:mypuma/show/signin.dart';

class Signinorreg extends StatefulWidget {
  const Signinorreg({super.key});

  @override
  State<Signinorreg> createState() => _SigninorregState();
}

class _SigninorregState extends State<Signinorreg> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            height: double.maxFinite,
            width: double.maxFinite,
            child: Image.asset("assets/images/njr.jpg",fit: BoxFit.cover,),
          ),
          Container(
            height: double.maxFinite,
            width: double.maxFinite,
            color: Colors.black.withOpacity(0.6),
          ),
          Positioned(
            left: 20,
            top: 100,

            child: Text(
              "YOU'RE READY!",
              style: TextStyle(
                color: Colors.white,
                fontSize: 35,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Positioned(
            left: 20,
            bottom: 190,
            child: Text("Would you like to login and experience\n"
                "the app to the fullest or continue\n"
                "exploring on your own?",
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                height: 1.5,
                fontWeight: FontWeight.bold
              ),),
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
                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (BuildContext context) {
                    return Signin();
                  }));
                },
                child: Text(
                  "SIGN IN OR REGISTER",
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
                  "EXPLORE THE APP",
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
