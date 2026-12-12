import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  void goToOnboarding() {
    Navigator.pushReplacementNamed(context, '/onboarding');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFEC54B),

      body: GestureDetector(
        onTap: goToOnboarding,

        child: Stack(
          children: [


            Positioned(
              bottom: 120,
              left: 80,

              child: Column(
                children: [

                  SvgPicture.asset(
                    "icons/logo.svg",
                    width: 226,
                    height: 276,
                  ),

                  const SizedBox(height: 20),



                ],
              ),
            ),

          ],
        ),
      ),
    );
  }
}