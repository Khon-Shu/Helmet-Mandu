import 'package:flutter/material.dart';

class CartProviders extends ChangeNotifier {
final List<Map<String, dynamic>> cart =[];

void addproduct(Map<String,dynamic> product){
  cart.add(product);
  notifyListeners();
}

void removeProduct(Map<String, dynamic> product){
  cart.remove(product);
  notifyListeners();
}
}
