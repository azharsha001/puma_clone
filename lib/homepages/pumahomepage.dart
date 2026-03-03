import 'package:flutter/material.dart';
import 'package:mypuma/products/pumaxfenty.dart';
import 'package:mypuma/products/speedcat.dart';

class PumaHomePage extends StatelessWidget {
  const PumaHomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: SafeArea(
          child: Column(
            children: [
              // Top App Bar
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    const Icon(Icons.search, size: 28),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.grey[100],
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          'Search...',
                          style: TextStyle(
                            color: Colors.grey[400],
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Icon(Icons.qr_code_scanner, size: 28),
                  ],
                ),
              ),

              // Category Pills
              SizedBox(
                height: 100,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  children: [
                    _buildCategoryPill('PALERMO'),
                    _buildCategoryPill('NITRO'),
                    _buildCategoryPill('MCFC'),
                    _buildCategoryPill('ALL-DAY\nSNEAKERS'),
                    _buildCategoryPill('BAGS'),
                  ],
                ),
              ),
              SizedBox(
                height: 150,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "FOR THE TRENDSETTERS",
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    Text("SPEEDCAT RETURNS IN NEW STYLE FOR THE"),
                    Text("SEASON"),
                  ],
                ),
              ),

              // Main Content
              Column(
                children: [
                  //Speedcat
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Row(
                        children: [
                          Stack(
                            children: [
                              InkWell(
                                onTap: () {
                                  Navigator.push(context, MaterialPageRoute(builder: (BuildContext context) {
                                    return Speedcat();
                                  }));
                                },
                                child: Container(
                                  height: 450,
                                  width: 350,
                                  child: Image.asset(
                                    "assets/images/iak.jpg",
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              Positioned(
                                bottom: 100,
                                left: 24,
                                child: Text(
                                  'SPEEDCAT',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 25,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 1.2,
                                    shadows: [
                                      Shadow(
                                        color: Colors.black.withOpacity(0.5),
                                        offset: const Offset(0, 2),
                                        blurRadius: 4,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              Positioned(
                                bottom: 80,
                                left: 24,
                                child: Text(
                                  'NOW AVAILABLE IN NEW COLOURS',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                    // letterSpacing: 1.2,
                                    shadows: [
                                      Shadow(
                                        color: Colors.black.withOpacity(0.5),
                                        offset: const Offset(0, 2),
                                        blurRadius: 4,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              Positioned(
                                bottom: 0,
                                left: 0,
                                right: 0,
                                child: Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 16,
                                    horizontal: 24,
                                  ),
                                  color: Colors.black,
                                  child: const Text(
                                    'SHOP NOW',
                                    textAlign: TextAlign.right,
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                      letterSpacing: 1.5,
                                    ),
                                  ),
                                ),
                              ),
                              Positioned(
                                top: 15,
                                left: 20,
                                child: Container(
                                  height: 25,
                                  width: 43,
                                  color: Colors.black,
                                  child: Center(
                                    child: Text(
                                      "NEW",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(width: 16),
                          Stack(
                            children: [
                              Container(
                                height: 450,
                                width: 350,
                                child: Image.asset(
                                  "assets/images/tania.jpeg",
                                  fit: BoxFit.cover,
                                ),
                              ),
                              Positioned(
                                bottom: 100,
                                left: 24,
                                child: Text(
                                  'SPEEDCAT BALLET',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 25,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 1.2,
                                    shadows: [
                                      Shadow(
                                        color: Colors.black.withOpacity(0.5),
                                        offset: const Offset(0, 2),
                                        blurRadius: 4,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              Positioned(
                                bottom: 80,
                                left: 24,
                                child: Text(
                                  'JUST DROPPED : METALLIC EDITION',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                    // letterSpacing: 1.2,
                                    shadows: [
                                      Shadow(
                                        color: Colors.black.withOpacity(0.5),
                                        offset: const Offset(0, 2),
                                        blurRadius: 4,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              Positioned(
                                bottom: 0,
                                left: 0,
                                right: 0,
                                child: Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 16,
                                  ),
                                  color: Colors.black,
                                  child: const Text(
                                    'SHOP NOW',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                      letterSpacing: 1.5,
                                    ),
                                  ),
                                ),
                              ),
                              Positioned(
                                bottom: 0,
                                left: 0,
                                right: 0,
                                child: Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 16,
                                    horizontal: 24,
                                  ),
                                  color: Colors.black,
                                  child: const Text(
                                    'SHOP NOW',
                                    textAlign: TextAlign.right,
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                      letterSpacing: 1.5,
                                    ),
                                  ),
                                ),
                              ),
                              Positioned(
                                top: 15,
                                left: 20,
                                child: Container(
                                  height: 25,
                                  width: 43,
                                  color: Colors.black,
                                  child: Center(
                                    child: Text(
                                      "NEW",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 10),
                  // FENTY x PUMA Banner
                  Stack(
                    children: [
                      Image.asset(
                        'assets/images/fnty.jpg', // You'll need to add this image
                        width: double.infinity,
                        height: 600,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            width: double.infinity,
                            height: 600,
                            color: Colors.grey[300],
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.image,
                                  size: 100,
                                  color: Colors.grey[400],
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  'FENTY x PUMA Image',
                                  style: TextStyle(color: Colors.grey[600]),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                      Positioned(
                        bottom: 80,
                        left: 24,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'FENTY x PUMA',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 42,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1.2,
                                shadows: [
                                  Shadow(
                                    color: Colors.black.withOpacity(0.3),
                                    offset: const Offset(0, 2),
                                    blurRadius: 4,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'BY RIHANNA',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                letterSpacing: 1.5,
                                shadows: [
                                  Shadow(
                                    color: Colors.black.withOpacity(0.3),
                                    offset: const Offset(0, 2),
                                    blurRadius: 4,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      Positioned(
                        bottom: 32,
                        right: 24,
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.push(context, MaterialPageRoute(builder: (BuildContext context) {
                              return ProductListPumaxFnty();
                            }));
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.black,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 32,
                              vertical: 16,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                          child: const Text(
                            'SHOP NOW',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1.5,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 25),
                  //Fast r nitro elite
                  Stack(
                    children: [
                      // Background image
                      SizedBox(
                        width: double.infinity,
                        height: 600,
                        child: Image.asset(
                          'assets/images/nitro.jpg', // replace with your asset
                          fit: BoxFit.cover,
                        ),
                      ),

                      // Dark overlay for better contrast
                      Positioned.fill(
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                Colors.black.withOpacity(0.85),
                              ],
                            ),
                          ),
                        ),
                      ),

                      // Texts and Buttons
                      Positioned(
                        bottom: 0,
                        left: 0,
                        right: 0,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 24.0,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: const [
                                  Text(
                                    "FAST-R-NITRO ELITE\n3",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 30,
                                      fontWeight: FontWeight.bold,
                                      letterSpacing: 1.3,
                                      height: 1.2,
                                    ),
                                  ),
                                  SizedBox(height: 8),
                                  Text(
                                    "PUMA X SAYSKY",
                                    style: TextStyle(
                                      color: Colors.white70,
                                      fontSize: 16,
                                      letterSpacing: 1.2,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 24),

                            // Buttons row
                            Row(
                              children: [
                                Expanded(
                                  child: Container(
                                    height: 70,
                                    color: Colors.black,
                                    child: TextButton(
                                      onPressed: () {},
                                      child: const Text(
                                        "FOR HIM",
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                          letterSpacing: 1.5,
                                          fontSize: 16,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                Container(
                                  height: 70,
                                  width: 3,
                                  color: Colors.white,
                                ),
                                Expanded(
                                  child: Container(
                                    height: 70,
                                    color: Colors.black,
                                    child: TextButton(
                                      onPressed: () {},
                                      child: const Text(
                                        "FOR HER",
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                          letterSpacing: 1.5,
                                          fontSize: 16,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Padding(
                  padding: const EdgeInsets.all(22.0),
                  child: Stack(
                    children: [
                      Row(
                        children: [
                          Stack(
                            children: [
                              Container(
                                height: 450,
                                width: 350,
                                color: Colors.black,
                                child: Image.asset(
                                  "assets/images/aston.jpg",
                                  fit: BoxFit.cover,
                                ),
                              ),
                              Positioned(
                                bottom: 15,
                                right: 30,
                                child: Text(
                                  "ASTON MARTIN ARMCO F1®\nTEAM",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                              Positioned(
                                top: 15,
                                left: 20,
                                child: Container(
                                  height: 25,
                                  width: 43,
                                  color: Colors.white,
                                  child: Center(
                                    child: Text(
                                      "NEW",
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(width: 16),
                          Stack(
                            children: [
                              Container(
                                height: 450,
                                width: 350,
                                color: Colors.black,
                                child: Image.asset(
                                  "assets/images/f1.jpg",
                                  fit: BoxFit.cover,
                                ),
                              ),
                              Positioned(
                                bottom: 15,
                                right: 30,
                                child: Text(
                                  "FORMULA 1",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(width: 16),
                          Stack(
                            children: [
                              Container(
                                height: 450,
                                width: 350,
                                color: Colors.black,
                                child: Image.asset(
                                  "assets/images/ferrari.jpg",
                                  fit: BoxFit.cover,
                                ),
                              ),
                              Positioned(
                                bottom: 15,
                                right: 30,
                                child: Text(
                                  "SCUDERIA FERRARI",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(width: 16),
                          Stack(
                            children: [
                              Container(
                                height: 450,
                                width: 350,
                                color: Colors.black,
                                child: Image.asset(
                                  "assets/images/bmw.jpg",
                                  fit: BoxFit.cover,
                                ),
                              ),
                              Positioned(
                                bottom: 15,
                                right: 30,
                                child: Text(
                                  "BMW M MOTORSPORT",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              //palermo
              Stack(
                children: [
                  // Background image
                  SizedBox(
                    width: double.infinity,
                    height: 600,
                    child: Image.asset(
                      'assets/images/palermo.jpg', // replace with your asset
                      fit: BoxFit.cover,
                    ),
                  ),

                  // Dark overlay for better contrast
                  Positioned.fill(
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            Colors.black.withOpacity(0.85),
                          ],
                        ),
                      ),
                    ),
                  ),

                  // Texts and Buttons
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 24.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: const [
                              Text(
                                "PALERMO",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 30,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 1.3,
                                  height: 1.2,
                                ),
                              ),
                              SizedBox(height: 8),
                              Text(
                                "From Pitch to the Streets ",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  letterSpacing: 1.2,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 24),

                        // Buttons row
                        Row(
                          children: [
                            Expanded(
                              child: Container(
                                height: 70,
                                color: Colors.black,
                                child: TextButton(
                                  onPressed: () {},
                                  child: const Text(
                                    "FOR HIM",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      letterSpacing: 1.5,
                                      fontSize: 16,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            Container(
                              height: 70,
                              width: 3,
                              color: Colors.white,
                            ),
                            Expanded(
                              child: Container(
                                height: 70,
                                color: Colors.black,
                                child: TextButton(
                                  onPressed: () {},
                                  child: const Text(
                                    "FOR HER",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      letterSpacing: 1.5,
                                      fontSize: 16,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              Stack(
                children: [
                  InkWell(
                    onTap: () {},
                    child: Container(
                      width: double.infinity,
                      height: 600,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            Colors.black.withOpacity(0.85),
                          ],
                        ),
                      ),
                      child: Image.asset(
                        "assets/images/voltage.jpg",
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 140,
                    left: 24,
                    child: Text(
                      'TURNED UP',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.2,
                        shadows: [
                          Shadow(
                            color: Colors.black.withOpacity(0.5),
                            offset: const Offset(0, 2),
                            blurRadius: 4,
                          ),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 120,
                    left: 24,
                    child: Text(
                      'MB.05 VOLTAGE',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        // letterSpacing: 1.2,
                        shadows: [
                          Shadow(
                            color: Colors.black.withOpacity(0.5),
                            offset: const Offset(0, 2),
                            blurRadius: 4,
                          ),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        vertical: 20,
                        horizontal: 24,
                      ),
                      color: Colors.black,
                      child: const Text(
                        'SHOP NOW',
                        textAlign: TextAlign.right,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.5,
                        ),
                      ),
                    ),
                  ),
                  // Positioned(
                  //   top: 15,
                  //   left: 20,
                  //   child: Container(
                  //     height: 25,
                  //     width: 43,
                  //     color: Colors.black,
                  //     child: Center(
                  //       child: Text(
                  //         "NEW",
                  //         style: TextStyle(
                  //           color: Colors.white,
                  //           fontWeight: FontWeight.bold,
                  //           fontSize: 12,
                  //         ),
                  //       ),
                  //     ),
                  //   ),
                  // ),
                ],
              ),
              SizedBox(
                height: 160,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "STEP INTO THE SPOTLIGHT",
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    Text(
                      "THE NEW DROP SHINES BRIGHT",
                      style: TextStyle(fontSize: 17),
                    ),
                  ],
                ),
              ),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Row(
                    children: [
                      Stack(
                        children: [
                          InkWell(
                            onTap: () {},
                            child: Container(
                              height: 500,
                              width: 350,
                              child: Image.asset(
                                "assets/images/repre.jpg",
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          Positioned(
                            bottom: 120,
                            left: 24,
                            child: Text(
                              'PUMA x REPRESENT',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 25,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1.2,
                                shadows: [
                                  Shadow(
                                    color: Colors.black.withOpacity(0.5),
                                    offset: const Offset(0, 2),
                                    blurRadius: 4,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Positioned(
                            bottom: 100,
                            left: 24,
                            child: Text(
                              'ELEVATED TERRACE STYLE',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                // letterSpacing: 1.2,
                                shadows: [
                                  Shadow(
                                    color: Colors.black.withOpacity(0.5),
                                    offset: const Offset(0, 2),
                                    blurRadius: 4,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Positioned(
                            bottom: 0,
                            left: 0,
                            right: 0,
                            child: Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(
                                vertical: 16,
                                horizontal: 24,
                              ),
                              color: Colors.black,
                              child: const Text(
                                'SHOP NOW',
                                textAlign: TextAlign.right,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 1.5,
                                ),
                              ),
                            ),
                          ),
                          // Positioned(
                          //   top: 15,
                          //   left: 20,
                          //   child: Container(
                          //     height: 25,
                          //     width: 43,
                          //     color: Colors.black,
                          //     child: Center(
                          //       child: Text(
                          //         "NEW",
                          //         style: TextStyle(
                          //           color: Colors.white,
                          //           fontWeight: FontWeight.bold,
                          //           fontSize: 12,
                          //         ),
                          //       ),
                          //     ),
                          //   ),
                          // ),
                        ],
                      ),
                      SizedBox(width: 20),
                      Stack(
                        children: [
                          Container(
                            height: 500,
                            width: 350,
                            child: Image.asset(
                              "assets/images/ripndip.jpg",
                              fit: BoxFit.cover,
                            ),
                          ),
                          Positioned(
                            bottom: 120,
                            left: 24,
                            child: Text(
                              'PUMA x RIPNDIP',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 25,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1.2,
                                shadows: [
                                  Shadow(
                                    color: Colors.black.withOpacity(0.5),
                                    offset: const Offset(0, 2),
                                    blurRadius: 4,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Positioned(
                            bottom: 100,
                            left: 24,
                            child: Text(
                              'A WORK OF ART',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                // letterSpacing: 1.2,
                                shadows: [
                                  Shadow(
                                    color: Colors.black.withOpacity(0.5),
                                    offset: const Offset(0, 2),
                                    blurRadius: 4,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Positioned(
                            bottom: 0,
                            left: 0,
                            right: 0,
                            child: Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              color: Colors.black,
                              child: const Text(
                                'SHOP NOW',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 1.5,
                                ),
                              ),
                            ),
                          ),
                          Positioned(
                            bottom: 0,
                            left: 0,
                            right: 0,
                            child: Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(
                                vertical: 16,
                                horizontal: 24,
                              ),
                              color: Colors.black,
                              child: const Text(
                                'SHOP NOW',
                                textAlign: TextAlign.right,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 1.5,
                                ),
                              ),
                            ),
                          ),
                          // Positioned(
                          //   top: 15,
                          //   left: 20,
                          //   child: Container(
                          //     height: 25,
                          //     width: 43,
                          //     color: Colors.black,
                          //     child: Center(
                          //       child: Text(
                          //         "NEW",
                          //         style: TextStyle(
                          //           color: Colors.white,
                          //           fontWeight: FontWeight.bold,
                          //           fontSize: 12,
                          //         ),
                          //       ),
                          //     ),
                          //   ),
                          // ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Row(
                    children: [
                      Stack(
                        children: [
                          InkWell(
                            onTap: () {},
                            child: Container(
                              height: 500,
                              width: 350,
                              child: Image.asset(
                                "assets/images/fnty.jpg",
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          Positioned(
                            bottom: 120,
                            left: 24,
                            child: Text(
                              'FENTY x PUMA',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 25,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1.2,
                                shadows: [
                                  Shadow(
                                    color: Colors.black.withOpacity(0.5),
                                    offset: const Offset(0, 2),
                                    blurRadius: 4,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Positioned(
                            bottom: 100,
                            left: 24,
                            child: Text(
                              'BY RIHANNA',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                // letterSpacing: 1.2,
                                shadows: [
                                  Shadow(
                                    color: Colors.black.withOpacity(0.5),
                                    offset: const Offset(0, 2),
                                    blurRadius: 4,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Positioned(
                            bottom: 0,
                            left: 0,
                            right: 0,
                            child: Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(
                                vertical: 16,
                                horizontal: 24,
                              ),
                              color: Colors.black,
                              child: const Text(
                                'SHOP NOW',
                                textAlign: TextAlign.right,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 1.5,
                                ),
                              ),
                            ),
                          ),
                          // Positioned(
                          //   top: 15,
                          //   left: 20,
                          //   child: Container(
                          //     height: 25,
                          //     width: 43,
                          //     color: Colors.black,
                          //     child: Center(
                          //       child: Text(
                          //         "NEW",
                          //         style: TextStyle(
                          //           color: Colors.white,
                          //           fontWeight: FontWeight.bold,
                          //           fontSize: 12,
                          //         ),
                          //       ),
                          //     ),
                          //   ),
                          // ),
                        ],
                      ),
                      SizedBox(width: 20),
                      Stack(
                        children: [
                          Container(
                            height: 500,
                            width: 350,
                            child: Image.asset(
                              "assets/images/asap.jpg",
                              fit: BoxFit.cover,
                            ),
                          ),
                          Positioned(
                            bottom: 120,
                            left: 24,
                            child: Text(
                              'A\$AP ROCKY x PUMA',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 25,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1.2,
                                shadows: [
                                  Shadow(
                                    color: Colors.black.withOpacity(0.5),
                                    offset: const Offset(0, 2),
                                    blurRadius: 4,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Positioned(
                            bottom: 100,
                            left: 24,
                            child: Text(
                              'A STORY OF MAKING',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                // letterSpacing: 1.2,
                                shadows: [
                                  Shadow(
                                    color: Colors.black.withOpacity(0.5),
                                    offset: const Offset(0, 2),
                                    blurRadius: 4,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Positioned(
                            bottom: 0,
                            left: 0,
                            right: 0,
                            child: Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              color: Colors.black,
                              child: const Text(
                                'SHOP NOW',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 1.5,
                                ),
                              ),
                            ),
                          ),
                          Positioned(
                            bottom: 0,
                            left: 0,
                            right: 0,
                            child: Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(
                                vertical: 16,
                                horizontal: 24,
                              ),
                              color: Colors.black,
                              child: const Text(
                                'SHOP NOW',
                                textAlign: TextAlign.right,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 1.5,
                                ),
                              ),
                            ),
                          ),
                          // Positioned(
                          //   top: 15,
                          //   left: 20,
                          //   child: Container(
                          //     height: 25,
                          //     width: 43,
                          //     color: Colors.black,
                          //     child: Center(
                          //       child: Text(
                          //         "NEW",
                          //         style: TextStyle(
                          //           color: Colors.white,
                          //           fontWeight: FontWeight.bold,
                          //           fontSize: 12,
                          //         ),
                          //       ),
                          //     ),
                          //   ),
                          // ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              Stack(
                children: [
                  // Background image
                  SizedBox(
                    width: double.infinity,
                    height: 600,
                    child: Image.asset(
                      'assets/images/city.jpg', // replace with your asset
                      fit: BoxFit.cover,
                    ),
                  ),

                  // Dark overlay for better contrast
                  Positioned.fill(
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            Colors.black.withOpacity(0.85),
                          ],
                        ),
                      ),
                    ),
                  ),

                  // Texts and Buttons
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 24.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: const [
                              Text(
                                "GAME READY",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 30,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 1.3,
                                  height: 1.2,
                                ),
                              ),
                              SizedBox(height: 8),
                              Text(
                                "WITH MAN CITY & EA SPORTS FC",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  letterSpacing: 1.2,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 24),

                        // Buttons row
                        Row(
                          children: [
                            Expanded(
                              child: Container(
                                height: 70,
                                color: Colors.black,
                                child: TextButton(
                                  onPressed: () {},
                                  child: const Text(
                                    "SHOP NOW",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      letterSpacing: 1.5,
                                      fontSize: 14,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            Container(
                              height: 70,
                              width: 3,
                              color: Colors.white,
                            ),
                            Expanded(
                              child: Container(
                                height: 70,
                                color: Colors.black,
                                child: TextButton(
                                  onPressed: () {},
                                  child: const Text(
                                    "SHOP COLLECTION",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      letterSpacing: 1.5,
                                      fontSize: 14,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.all(34.0),
                    child: Text(
                      "TRENDING NOW",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 340,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      children: [
                        _buildProductCard(
                          image: 'https://images.puma.com/image/upload/f_auto,q_auto,b_rgb:fafafa,w_750,h_750/global/392725/02/sv01/fnd/IND/fmt/png/Blktop-Rider-Suede-Sneakers',
                          name: 'Blktop Rider Suede Sneakers',
                          price: '₹5,849',
                          discount: '(35% OFF)',
                          originalPrice: '₹8,999',
                        ),
                        const SizedBox(width: 16),
                        _buildProductCard(
                          image: 'https://images.puma.com/image/upload/f_auto,q_auto,b_rgb:fafafa,w_2000,h_2000/global/402603/01/sv01/fnd/IND/fmt/png/Club-Kayzer-Superior-Cushioning-Casual-Shoes',
                          name: 'Club Kayzer Superior Cushioning',
                          price: '₹4,119',
                          discount: '(25% OFF)',
                          originalPrice: '₹5,499',
                        ),
                        const SizedBox(width: 16),
                        _buildProductCard(
                          image: 'https://images.puma.com/image/upload/f_auto,q_auto,b_rgb:fafafa,w_2000,h_2000/global/312076/06/sv01/fnd/IND/fmt/png/Conduct-Pro-Lightweight-Running-Shoes',
                          name: 'Conduct Pro Lightweight Sneakers',
                          price: '₹8,999',
                          discount: '',
                          originalPrice: '',
                        ),
                        const SizedBox(width: 16),
                        _buildProductCard(
                          image: 'https://images.puma.com/image/upload/f_auto,q_auto,b_rgb:fafafa,w_750,h_750/global/403649/01/sv01/fnd/IND/fmt/png/PUMA-x-RIPNDIP-Inverse-Sneakers',
                          name: 'PUMA x RIPNDIP Inverse Sneakers',
                          price: '₹11,999',
                          discount: '',
                          originalPrice: '',
                        ),
                        _buildProductCard(
                          image: 'https://images.puma.com/image/upload/f_auto,q_auto,b_rgb:fafafa,w_750,h_750/global/309110/01/sv01/fnd/IND/fmt/png/PUMA-x-ASTON-MARTIN-ARAMCO-F1%C2%AE-TEAM-Inverse-Sneakers',
                          name: 'PUMA x ASTON MARTIN ARAMCO F1® TEAM Inverse Sneakers',
                          price: '₹11,999',
                          discount: '',
                          originalPrice: '',
                        ),
                        const SizedBox(width: 16),
                        _buildProductCard(
                          image: "https://images.puma.com/image/upload/f_auto,q_auto,b_rgb:fafafa,w_750,h_750/global/107355/01/sv01/fnd/IND/fmt/png/FUTURE-ULTIMATE-FG/AG-Men's-Football-Boots",
                          name: "FUTURE ULTIMATE FG/AG Men's Football Boots",
                          price: '₹9,999',
                          discount: '(50% OFF)',
                          originalPrice: '₹19,999',
                        ),
                        const SizedBox(width: 16),
                        _buildProductCard(
                          image: "https://images.puma.com/image/upload/f_auto,q_auto,b_rgb:fafafa,w_750,h_750/global/392327/03/sv01/fnd/IND/fmt/png/Trinity-Mid-Hybrid-Men's-Lightweight-Sneakers",
                          name: "Trinity Mid Hybrid Men's Lightweight Sneakers",
                          price: '₹5,399',
                          discount: '(20% OFF)',
                          originalPrice: '₹8,999',
                        ),
                        const SizedBox(width: 16),
                        _buildProductCard(
                          image: 'https://images.puma.com/image/upload/f_auto,q_auto,b_rgb:fafafa,w_2000,h_2000/global/308889/01/fnd/IND/fmt/png/F1-Inhale-75-YRS-Sneakers',
                          name: 'F1 Inhale 75 YRS Sneakers',
                          price: '₹10,999',
                          discount: '',
                          originalPrice: '',
                        ),
                        const SizedBox(width: 16),
                        _buildProductCard(
                          image: "https://images.puma.com/image/upload/f_auto,q_auto,b_rgb:fafafa,w_750,h_750/global/309173/02/fnd/IND/fmt/png/Ferrari-Caven-2.0-Kids'-Stylish-Sneakers",
                          name: 'Ferrari Caven 2.0 Kids Stylish Sneakers',
                          price: '₹5,999',
                          discount: '(35% OFF)',
                          originalPrice: '₹8,999',
                        ),
                        const SizedBox(width: 16),
                        _buildProductCard(
                          image: 'https://images.puma.com/image/upload/f_auto,q_auto,b_rgb:fafafa,w_750,h_750/global/402995/03/fnd/IND/fmt/png/Speedcat-Plus-Sneakers',
                          name: 'Speedcat Plus Sneakers',
                          price: '₹8,849',
                          discount: '(35% OFF)',
                          originalPrice: '₹11,999',
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryPill(String text) {
    return Container(
      margin: const EdgeInsets.only(right: 12),
      child: Container(
        padding: const EdgeInsets.all(3),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFFE91E63), Color(0xFF2196F3), Color(0xFFFFEB3B)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          shape: BoxShape.circle,
        ),
        child: Container(
          width: 80,
          height: 80,
          decoration: const BoxDecoration(
            color: Color(0xEAFF5100),
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Text(
              text,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.bold,
                color: Colors.black,
                height: 1.2,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProductCard({
    required String image,
    required String name,
    required String price,
    required String discount,
    required String originalPrice,
  }) {
    return Container(
      width: 165,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Product Image
          Container(
            height: 200,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(8),
              ),
            ),
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(8),
              ),
              child: Image.network(
                image,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Center(
                    child: Icon(Icons.image, size: 60, color: Colors.grey[400]),
                  );
                },
              ),
            ),
          ),

          // Product Details
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Product Name
                Text(
                  name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 8),

                // Price Section
                Row(
                  children: [
                    Text(
                      price,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFFE91E63),
                      ),
                    ),
                    if (discount.isNotEmpty) ...[
                      const SizedBox(width: 6),
                      Text(
                        discount,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFFE91E63),
                        ),
                      ),
                    ],
                  ],
                ),

                // Original Price (if exists)
                if (originalPrice.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(
                    originalPrice,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                      decoration: TextDecoration.lineThrough,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
