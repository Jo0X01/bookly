import "package:bookly/core/const/app_strings.dart";
import "package:bookly/features/splash/view/screens/splash_screen.dart";
import "package:flutter/material.dart";
import "package:get/get.dart";


void main(){
  runApp(const BooklyApp());
}


class BooklyApp extends StatelessWidget {
  const BooklyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      theme: ThemeData.dark().copyWith(primaryColor: Color(AppColors.mainColor)),
      initialRoute: AppRoutes.splashScreen,
      routes: {
        AppRoutes.splashScreen : (context) => const SplashScreen()
      },
    );
  }
}