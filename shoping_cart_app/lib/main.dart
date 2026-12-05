import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shoping_cart_app/providers/cart_provider.dart';
import 'package:shoping_cart_app/providers/home_provider.dart';
import 'package:shoping_cart_app/screens/cart/cart_screen.dart';
import 'package:shoping_cart_app/screens/home/home_screen.dart';
import 'package:shoping_cart_app/screens/main/main_screen.dart';

void main(){
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<CartProvider>(create: (context) => CartProvider()),
        ChangeNotifierProvider<HomeProvider>(create: (context) => HomeProvider()..loadData()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: MainScreen()
      ),
    );
  }
}
