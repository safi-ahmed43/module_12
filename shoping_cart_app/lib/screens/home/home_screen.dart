import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shoping_cart_app/core/app_colors.dart';
import 'package:shoping_cart_app/providers/home_provider.dart';
import 'package:shoping_cart_app/widgets/product_card.dart';

import '../../widgets/custom_app_bar.dart';
import '../../widgets/search_bar_delegate.dart';
import '../../widgets/wave_clipper.dart';

class HomeScreen extends StatelessWidget {
  final VoidCallback goToCart;
  const HomeScreen({super.key, required this.goToCart});

  @override
  Widget build(BuildContext context) {
    final homeProvider = context.watch<HomeProvider>();
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(child: Container(color: Colors.white)),

          ClipPath(
            clipper: TriangleClipper(),
            child: Container(
              height: 210,
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppColors.primary, AppColors.lightGreen],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
          ),
          CustomScrollView(
            slivers: [
              CustomAppBar(goToCart: goToCart,),
              SliverPersistentHeader(
                pinned: true,
                delegate: SearchBarDelegate(),
              ),
              SliverPadding(
                padding: EdgeInsets.all(12),
                sliver: SliverGrid(
                  delegate: SliverChildBuilderDelegate((context, index) {
                    final product = homeProvider.filteredProductList[index];
                      return ProductCard(product: product);
                  }, childCount: homeProvider.filteredProductList.length),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 0.7,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}



