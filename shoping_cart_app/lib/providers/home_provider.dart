import 'package:flutter/widgets.dart';
import 'package:shoping_cart_app/core/product_data.dart';
import 'package:shoping_cart_app/models/product_model.dart';

class HomeProvider extends ChangeNotifier{
  List<Product> products = [];
  List<Product> filteredProductList = [];
  String querySearch = '';
  Future<void> loadData() async{
    products=await ProductData().loadProducts();
    filteredProductList = products;
    notifyListeners();
  }

  void updateSearch(String query){
    querySearch = query;
    filteredProductList =products.where((product) => product.name.toLowerCase().contains(query.toLowerCase())).toList();
    notifyListeners();
  }

}