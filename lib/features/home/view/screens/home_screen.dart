import 'package:bookly/core/const/app_strings.dart';
import 'package:bookly/features/details/view/screens/details_screen.dart';
import 'package:bookly/features/home/view/widgets/best_book_card_item.dart';
import 'package:bookly/shared/widgets/feature_book_card_item.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const String routeName = AppRoutes.homeScreen;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actionsPadding: EdgeInsets.symmetric(horizontal: 20),
        automaticallyImplyLeading: false,
        leadingWidth: (MediaQuery.of(context).size.width * 0.3).clamp(70, 90),
        leading: Padding(
          padding: const EdgeInsets.only(left: 18),
          child: Image.asset(AppImages.appLogo, fit: BoxFit.contain),
        ),
        actions: [Icon(Icons.search, size: 28)],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 6,
          children: [
            Container(
              margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
              height: MediaQuery.of(context).size.height * 0.30,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 30,
                itemBuilder: (context, i) => FeatureBookCardItem(
                  width: MediaQuery.of(context).size.width / 2.5,
                  isFirst: i == 0,
                  onTap: () {
                    Get.to(DetailsScreen());
                  },
                  image:
                      'https://cdn.cinematerial.com/p/297x/g6owmtij/young-washington-movie-poster.jpg?v=1773326566',
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Text("Best Seller"),
            ),
            Container(
              padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 15),
              child: ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                scrollDirection: Axis.vertical,
                itemCount: 30,
                itemBuilder: (context, i) => BestBookCardItem(
                  image:
                      'https://cdn.cinematerial.com/p/297x/g6owmtij/young-washington-movie-poster.jpg?v=1773326566',
                  rate: 4.7,
                  title: 'asdsadsad',
                  auther: 'sadadssaddsa',
                  price: '1.5 \$',
                  views: 2145,
                  onTap: () {
                    Get.to(DetailsScreen());
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
