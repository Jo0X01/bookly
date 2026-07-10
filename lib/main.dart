import "package:bookly/core/const/app_strings.dart";
import "package:bookly/features/details/view/screens/details_screen.dart";
import "package:bookly/features/home/view/screens/home_screen.dart";
import "package:bookly/features/splash/view/screens/splash_screen.dart";
import "package:flutter/material.dart";
import "package:get/get.dart";

void main() {
  runApp(const BooklyApp());
}

class BooklyApp extends StatelessWidget {
  const BooklyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        primaryColor: Color(AppColors.mainColor),
      ),
      initialRoute: SplashScreen.routeName,
      routes: {
        SplashScreen.routeName: (context) => const SplashScreen(),
        HomeScreen.routeName: (context) => const HomeScreen(),
        DetailsScreen.routeName: (context) => const DetailsScreen(),
      },
    );
  }
}
