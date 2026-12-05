import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:shoping_cart_app/screens/cart/cart_screen.dart';
import 'package:shoping_cart_app/screens/categorie/categories_screen.dart';
import 'package:shoping_cart_app/screens/home/home_screen.dart';
import 'package:shoping_cart_app/screens/profile/profile_screen.dart';
import 'package:shoping_cart_app/widgets/custom_nav_bar.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {

  int currentIndex = 0;
  void goToHome() {
    setState(() {
      currentIndex = 0;
    });
  }
  void goToCart() {
    setState(() {
      currentIndex = 2;
    });
  }
  @override
  Widget build(BuildContext context) {
    final List<Widget> screens = [
      HomeScreen(goToCart:goToCart),
      CategoriesScreen(),
      CartScreen(toContinueShoping:goToHome),
      ProfileScreen(),
    ];
    return Scaffold(
      body: screens[currentIndex],
      bottomNavigationBar: CustomNavBar(
        currentIndex: currentIndex,
        onTap: (value) {
          setState(() {
            currentIndex = value;
          });
        },
      ),
    );
  }
}
