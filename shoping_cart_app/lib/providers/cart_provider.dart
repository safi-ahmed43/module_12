import 'package:flutter/material.dart';
import 'package:shoping_cart_app/models/cart_model.dart';
import 'package:shoping_cart_app/models/product_model.dart';

class CartProvider extends ChangeNotifier{
  List<CartModel> cartItems=[];
  
  void addToCart(Product product) {
    int index =cartItems.indexWhere((pId) => pId.product.id == product.id);
    if(index== -1){
      cartItems.add(CartModel(product: product, quantity: 1));
    }else{
      cartItems[index].quantity++;
    }
    notifyListeners();
  }


  void removeFromCart(Product product) {
    cartItems.removeWhere((item) => item.product == product);
    notifyListeners();
  }

  void increment(Product product) {
    int index = cartItems.indexWhere((item) => item.product == product);

    if(index != -1){
      cartItems[index].quantity++;
      notifyListeners();
    }
  }
  void decrement(Product product) {
    int index = cartItems.indexWhere((item) => item.product == product);

    if(index == -1) return;
    if(cartItems[index].quantity==1){
      cartItems.removeAt(index);
    }else{
      cartItems[index].quantity--;
    }
    notifyListeners();
  }

  void clearCart(){
    cartItems.clear();
    notifyListeners();
  }

  int get totalItem => cartItems.fold(0, (prev,sum) => prev + sum.quantity);

  double get subTotal => cartItems.fold(0, (prev, sum) => prev + (sum.quantity * sum.product.price));

  double get discount => subTotal > 2000 ? subTotal * (10/100): 0;
  double get total => subTotal - discount;

}