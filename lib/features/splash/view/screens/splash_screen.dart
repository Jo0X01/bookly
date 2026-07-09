import 'package:bookly/core/const/app_strings.dart';
import 'package:bookly/features/home/view/screens/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_animate/flutter_animate.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  static const String routeName = AppRoutes.splashScreen;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Image.asset(AppImages.appLogo)
            .animate(
              autoPlay: true,
              onComplete: (controller) {
                Future.delayed(Duration(seconds: 2), () {
                  if (context.mounted) {
                    Get.to(HomeScreen());
                  }
                });
              },
            )
            .fadeIn(duration: 700.ms)
            .move(delay: Duration(seconds: 1), duration: 400.ms),
      ),
    );
  }
}
