import 'package:bookly/core/const/app_strings.dart';
import 'package:bookly/features/home/presentation/view/widgets/best_seller_books_list_view.dart';
import 'package:bookly/features/home/presentation/view/widgets/featured_books_list_view.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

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
        actions: [
          IconButton(
            icon: Icon(Icons.search, size: 28),
            onPressed: () => context.push(AppRoutes.searchScreen),
          ),
        ],
      ),
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(child: FeatureBooksListView()),
            SliverToBoxAdapter(
              child: Container(
                margin: EdgeInsets.symmetric(vertical: 10),
                child: Text("Best Seller"),
              ),
            ),
            SliverToBoxAdapter(child: BestSellerBooksListView()),
          ],
        ),
      ),
    );
  }
}
