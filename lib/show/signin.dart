import 'package:flutter/material.dart';
import 'package:mypuma/show/register.dart';
import 'package:mypuma/show/signup.dart';

class Signin extends StatefulWidget {
  const Signin({super.key});

  @override
  State<Signin> createState() => _SigninState();
}

class _SigninState extends State<Signin> {
  List<Widget> pages = [Signup(), Register()];
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: pages.length,
      child: Scaffold(
        appBar: AppBar(
          title: Center(
            child: Text(
              "ACCOUNT",
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
          ),
          actions: [
            IconButton(
              onPressed: () {},
              icon: Icon(Icons.clear, color: Colors.black, size: 30),
            ),
          ],

          backgroundColor: Colors.white,
          bottom: const TabBar(
            isScrollable: false,
            labelColor: Colors.black,
            unselectedLabelColor: Colors.black45,
            indicatorColor: Colors.black,
            indicatorSize: TabBarIndicatorSize.tab,
            tabs: [
              Tab(text: "SIGN IN",),
              Tab(text: "REGISTER",),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            Signup(),
            Register(),
          ],
        ),
      ),
    );
  }
}
