import 'package:bookly/core/const/app_strings.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';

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
                    context.push(AppRoutes.homeScreen);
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
