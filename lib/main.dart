import 'package:flutter/material.dart';
import 'package:mypuma/products/cartprovider.dart';
import 'package:mypuma/products/wishproviders.dart';
import 'package:mypuma/show/cookies.dart';
import 'package:mypuma/homepages/maindash.dart';
import 'package:mypuma/homepages/pumahomepage.dart';
import 'package:mypuma/show/signin.dart';
import 'package:mypuma/show/signinOrReg.dart';
import 'package:mypuma/show/signup.dart';
import 'package:mypuma/show/splash.dart';
import 'package:mypuma/show/tutorial1.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => WishlistProvider()),
        ChangeNotifierProvider(create: (_) => FilterProvider()),
        ChangeNotifierProvider(create: (_) => CartProvider()),
      ],
      child: const MyApp(),
    ),
  );
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Splash(),
    );
  }
}

