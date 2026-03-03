import 'package:flutter/material.dart';

class Motorsport extends StatelessWidget {
  const Motorsport({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 8.0),
            child: SizedBox(
              height: 80,
              child: Row(
                children: [
                  SizedBox(
                    height: 75,
                    width: 70,
                    child: Image.asset(
                      "assets/images/logo2.png",
                      fit: BoxFit.contain,
                    ),
                  ),
                  SizedBox(width: 10),
                  Text(
                    'SHOP ALL MOTORSPORT',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(width: 45),
                  Icon(Icons.arrow_forward_ios),
                ],
              ),
            ),
          ),
          Divider(),
          SizedBox(
            height: 80,
            child: Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 8),
                  child: SizedBox(
                    height: 75,
                    width: 70,
                    child: Image.asset(
                      "assets/images/new.png",
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
                SizedBox(width: 10),
                Text(
                  'MOTORSPORT STORE',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                SizedBox(width: 72),
                Icon(Icons.arrow_forward_ios),
              ],
            ),
          ),
          Divider(),
          Padding(
            padding: const EdgeInsets.only(left: 8.0),
            child: SizedBox(
              height: 80,
              child: Row(
                children: [
                  SizedBox(
                    height: 75,
                    width: 70,
                    child: Image.asset(
                      "assets/images/logo2.png",
                      fit: BoxFit.contain,
                    ),
                  ),
                  SizedBox(width: 10),
                  Text(
                    'SCUDERIA FERRARI',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(width: 118),
                  Icon(Icons.arrow_forward_ios),
                ],
              ),
            ),
          ),
          Divider(),
          Padding(
            padding: const EdgeInsets.only(left: 8.0),
            child: SizedBox(
              height: 80,
              child: Row(
                children: [
                  SizedBox(
                    height: 75,
                    width: 70,
                    child: Image.asset(
                      "assets/images/logo2.png",
                      fit: BoxFit.contain,
                    ),
                  ),
                  SizedBox(width: 10),
                  Text(
                    'BMW M MOTORSPORT',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(width: 105),
                  Icon(Icons.arrow_forward_ios),
                ],
              ),
            ),
          ),
          Divider(),
          Padding(
            padding: const EdgeInsets.only(left: 8.0),
            child: SizedBox(
              height: 80,
              child: Row(
                children: [
                  SizedBox(
                    height: 75,
                    width: 70,
                    child: Image.asset(
                      "assets/images/logo2.png",
                      fit: BoxFit.contain,
                    ),
                  ),
                  SizedBox(width: 10),
                  Text(
                    'ASTON MARTIN',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(width: 105),
                  Icon(Icons.arrow_forward_ios),
                ],
              ),
            ),
          ),
          Divider(),
          Padding(
            padding: const EdgeInsets.only(left: 8.0),
            child: SizedBox(
              height: 80,
              child: Row(
                children: [
                  SizedBox(
                    height: 75,
                    width: 70,
                    child: Image.asset(
                      "assets/images/logo2.png",
                      fit: BoxFit.contain,
                    ),
                  ),
                  SizedBox(width: 10),
                  Text(
                    'FORMULA 1',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(width: 100),
                  Icon(Icons.arrow_forward_ios),
                ],
              ),
            ),
          ),
          Divider(),
          Padding(
            padding: const EdgeInsets.only(left: 8.0),
            child: SizedBox(
              height: 80,
              child: Row(
                children: [
                  SizedBox(
                    height: 75,
                    width: 70,
                    child: Image.asset(
                      "assets/images/logo2.png",
                      fit: BoxFit.contain,
                    ),
                  ),
                  SizedBox(width: 10),
                  Text(
                    'PORSCHE LEGACY',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(width: 118),
                  Icon(Icons.arrow_forward_ios),
                ],
              ),
            ),
          ),
          Divider(),
        ],
      ),
    );
  }
}
