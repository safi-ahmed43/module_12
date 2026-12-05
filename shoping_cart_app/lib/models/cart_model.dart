import 'package:shoping_cart_app/models/product_model.dart';

class CartModel {
  final Product product;
  int quantity;
  CartModel({required this.product, required this.quantity});
}