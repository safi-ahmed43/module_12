import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shoping_cart_app/providers/cart_provider.dart';

import '../core/app_colors.dart';
import 'icon_badge.dart';

class CustomAppBar extends StatelessWidget {
  final VoidCallback goToCart;
  const CustomAppBar({super.key, required this.goToCart});

  @override
  Widget build(BuildContext context) {
    final itemCount = context.watch<CartProvider>().totalItem;
    return SliverAppBar(
      title: Row(
        children: [
          Icon(Icons.shopify_outlined, color: AppColors.lightGreen, size: 60),
          Expanded(
            child: ListTile(
              textColor: Colors.white,
              titleTextStyle: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
              subtitleTextStyle: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
              title: Text('ShopEasy'),
              subtitle: Text('Shop Smart ,Live Better'),
            ),
          ),
        ],
      ),
      backgroundColor: AppColors.primary,
      actions: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              IconButton(
                onPressed: goToCart,
                icon: Icon(
                  Icons.shopping_cart_outlined,
                  color: AppColors.lightGreen,
                  size: 35,
                ),
              ),
              if (itemCount > 0)
                Positioned(
                  top: -6,
                  right: -6,
                  child: IconBadge(count: itemCount),
                ),
            ],
          ),
        ),
        SizedBox(width: 10),
      ],
    );
  }
}
