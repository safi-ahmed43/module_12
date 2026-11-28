import 'package:flutter/cupertino.dart';

class BulbProvider extends ChangeNotifier{
  bool isSwitched = false;

  void switchBulb(bool value){
    isSwitched = value;
    notifyListeners();
  }
}