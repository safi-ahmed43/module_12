import 'package:flutter/material.dart';
import 'package:shoping_cart_app/core/app_colors.dart';

import '../../../widgets/search_bar_delegate.dart';
import '../../../widgets/wave_clipper.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
              child: Container(
            color: Colors.white,
          )),

          ClipPath(
            clipper: TriangleClipper(),
            child: Container(
              height: 210,
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: [
                  AppColors.primary,
                  AppColors.lightGreen
                ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter
                )
              ),
            ),
          ),
          CustomScrollView(
          slivers: [
            SliverAppBar(
              title: Row(
                children: [
                  Icon(Icons.shopify_outlined, color: AppColors.lightGreen,size: 60,),
                  Expanded(
                    child: ListTile(
                      textColor: Colors.white,
                      titleTextStyle: TextStyle(fontSize: 25,fontWeight: FontWeight.bold),
                      subtitleTextStyle: TextStyle(fontSize: 15,fontWeight: FontWeight.w500 ),
                      title: Text('ShopEasy'),
                      subtitle: Text('Shop Smart ,Live Better'),
                    ),
                  ),
                ],
              ),
              backgroundColor: AppColors.primary,
              actions: [
                Icon(Icons.shopping_cart_outlined,color: AppColors.lightGreen, size: 40,)
              ],
            ),
            SliverPersistentHeader(
              pinned: true,
                delegate: SearchBarDelegate()
            )
          ],
        ),
        ]
      ),
    );
  }
}

