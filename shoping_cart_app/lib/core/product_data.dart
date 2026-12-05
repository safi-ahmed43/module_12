import 'dart:convert';

import '../models/product_model.dart';

const String productJson = '''
  {
    "products": [
      {
        "id": 1,
        "name": "Wireless Earbuds",
        "price": 1200,
        "image": "assets/images/earbuds.png"
      },
      {
        "id": 2,
        "name": "Smart Watch",
        "price": 2500,
        "image": "assets/images/smart_watch.png"
      },
      {
        "id": 3,
        "name": "Headphones",
        "price": 1800,
        "image": "assets/images/headphones.png"
      },
      {
        "id": 4,
        "name": "Backpack",
        "price": 1500,
        "image": "assets/images/backpack.png"
      },
      {
        "id": 5,
        "name": "Sneakers",
        "price": 2200,
        "image": "assets/images/sneakers.png"
      },
      {
        "id": 6,
        "name": "Water Bottle",
        "price": 500,
        "image": "assets/images/water_bottle.png"
      }
    ]
  }
''';

class ProductData {
  Future<List<Product>> loadProducts() async {
    final decodeData = jsonDecode(productJson);
    final List<Product> products = (decodeData['products'] as List).map((item) => Product.fromJson(item)).toList();
    return products;

  }
}
