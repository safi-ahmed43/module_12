import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shoping_cart_app/providers/cart_provider.dart';
import 'package:shoping_cart_app/widgets/icon_badge.dart';

import '../core/app_colors.dart';

class CustomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  const CustomNavBar({super.key, required this.currentIndex, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final itemCount = context.watch<CartProvider>().totalItem;
    return Container(
      margin: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(25),
        child: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          backgroundColor: AppColors.lightGreen,
          selectedItemColor: AppColors.primary,
          unselectedItemColor: AppColors.textSecondary,
          selectedFontSize: 16,
          unselectedFontSize: 14,
          elevation: 10,
          currentIndex: currentIndex,
          onTap: onTap,
          items: [
            const BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
            const BottomNavigationBarItem(
              icon: Icon(Icons.grid_view_sharp),
              label: 'Categories',
            ),
            BottomNavigationBarItem(
              icon: Stack(
                  clipBehavior: Clip.none,
                  children: [
                const Icon(Icons.shopping_cart_outlined),
                if(itemCount > 0)
                  Positioned(
                    top: -8,
                    right: -12,
                    child: IconBadge(count: itemCount),
                  )
              ]
              ),
              label: 'Cart',
            ),
            const BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
          ],
        ),
      ),
    );
  }
}
