import 'package:flutter/material.dart';
import 'package:mypuma/show/signinOrReg.dart';

class Cookies extends StatefulWidget {
  const Cookies({super.key});

  @override
  State<Cookies> createState() => _CookiesState();
}

class _CookiesState extends State<Cookies> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: Colors.black87,
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'WE USE COOKIES FOR A BETTER USER EXPERIENCE.',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.5,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Our website uses cookies and similar technologies (hereinafter "cookies") by default only to ensure basic website functions/settings. If you wish to keep this default setting, click on "COOKIE SETTINGS" and "SAVE SETTINGS". You can also change these preferences in the "COOKIE SETTINGS" and allow cookies for more convenience and personalization features and/or for targeted advertising. By clicking on "ACCEPT ALL COOKIES", you allow us to use cookies for ALL purposes described in the "COOKIE SETTINGS".',
              style: TextStyle(
                color: Colors.white,
                fontSize: 14,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 200),
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.zero,),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    textStyle: const TextStyle(
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                    ),
                  ),
                  onPressed: () {
                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (BuildContext context) {
                      return Signinorreg();
                    }));
                  },
                  child: const Text('ACCEPT ALL COOKIES'),
                ),
                const SizedBox(height: 16),
                OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.zero,),
                    side: const BorderSide(color: Colors.white),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    textStyle: const TextStyle(
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                    ),
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () {

                  },
                  child: const Text('MANAGE SETTINGS'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
