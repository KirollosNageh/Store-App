import 'package:flowerstore/pages/home_page.dart';
import 'package:flowerstore/pages/update_product_page.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const FlowerStore());
}

class FlowerStore extends StatelessWidget {
  const FlowerStore({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: HomePage.routeName,
      routes: {
        HomePage.routeName: (context) => const HomePage(),
        UpdateProductPage.routeName: (context) => UpdateProductPage(),
      },
    );
  }
}
