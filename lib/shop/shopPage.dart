import 'package:flutter/material.dart';
import 'package:mypuma/shop/motorsport.dart';
import 'package:mypuma/shop/new.dart';
import 'package:mypuma/shop/sports.dart';
import 'package:mypuma/shop/women.dart';

import 'men.dart';

class Shoppage extends StatefulWidget {
  const Shoppage({super.key});

  @override
  State<Shoppage> createState() => _ShoppageState();
}

class _ShoppageState extends State<Shoppage> {
  List<Widget> pages = [New(), Men(), Women(), Sports(), Motorsport()];
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: pages.length,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          leading: Icon(Icons.search, size: 27),
          title: Text(
            'Search...',
            style: TextStyle(color: Colors.grey, fontSize: 16),
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Icon(Icons.qr_code_scanner, size: 27),
            ),
          ],
          // --- START OF MODIFIED SECTION ---
          bottom: PreferredSize(
            // 1. Set the total height for your text + tab bar
            //    (e.g., 50px for text + 50px for tabs = 100px)
            //    You can adjust this value!
            preferredSize: const Size.fromHeight(100.0), // <-- MODIFIED
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start, // Aligns text to the left
              children: [
                // 2. This is your new Text widget
                const Padding(
                  padding: EdgeInsets.fromLTRB(25.0, 12.0, 16.0, 8.0),
                  child: Text(
                    "SHOP", // <-- MODIFIED
                    style: TextStyle(
                      fontSize: 22.0,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ),

                TabBar(
                  isScrollable: false,
                  labelColor: Colors.black,
                  unselectedLabelColor: Colors.black45,
                  indicatorColor: Colors.brown,
                  indicatorWeight: 3,
                  indicatorAnimation: TabIndicatorAnimation.elastic,
                  indicatorSize: TabBarIndicatorSize.tab,
                  tabs: [
                    Tab(text: "NEW"),
                    Tab(text: "MEN"),
                    Tab(text: "WOMEN"),
                    Tab(text: "SPORTS"),
                    Tab(text: "MOTORSPORTS"),
                  ],
                ),
              ],
            ),
          ),
        ),
        body: TabBarView(
          children: [New(), Men(), Women(), Sports(), Motorsport()],
        ),
      ),
    );
  }
}