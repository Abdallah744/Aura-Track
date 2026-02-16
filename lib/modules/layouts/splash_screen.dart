import 'package:animated_splash_screen/animated_splash_screen.dart';
import 'package:aura_track/modules/layouts/home_layout.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AnimatedSplashScreen(
      splash: LottieBuilder.asset('assets/animations/Happy Spaceman.json'),
      splashTransition: SplashTransition.fadeTransition,
      duration: 2000,
      nextScreen: const HomeLayout(),
      backgroundColor: Colors.pinkAccent.shade400,
      splashIconSize: 250,
    );
  }
}
