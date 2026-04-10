import 'package:flutter/material.dart';
import '../model/Api_model.dart';
import '../services/api_service.dart';

class ProductProvider with ChangeNotifier {
  List<Data> _products = [];
  bool _isLoading = false;
  String _error = '';

  List<Data> get products => _products;
  bool get isLoading => _isLoading;
  String get error => _error;

  Future<void> fetchProducts() async {
    _isLoading = true;
    _error = '';
    notifyListeners();

    try {
      _products = await ApiService.fetchData();
    } catch (e) {
      _error = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }
}