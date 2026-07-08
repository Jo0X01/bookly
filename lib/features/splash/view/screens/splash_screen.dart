import 'package:bookly/core/const/app_strings.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Image.asset(AppImages.appLogo)
            .animate(
              autoPlay: true,
              onComplete: (controller) {
                Future.delayed(Duration(seconds: 2), () {
                  if (context.mounted) {}
                });
              },
            )
            .fadeIn(duration: 700.ms)
            .move(delay: Duration(seconds: 1), duration: 400.ms),
      ),
    );
  }
}
