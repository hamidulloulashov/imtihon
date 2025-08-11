import 'package:flutter/material.dart';
import 'package:imtihon/core/client.dart';
import 'package:imtihon/data/models/home_page_model/chefs_models.dart';

class ChefViewModels extends ChangeNotifier {
  int _selectedIndex = 0;
  List<ChefsModels> chef = [];

  bool _isLoading = false;
  String? _error;

  int get selectedIndex => _selectedIndex;
  bool get isLoading => _isLoading;
  String? get error => _error;

  void selectMeal(int index) {
    _selectedIndex = index;
    notifyListeners();
  }

  Future<void> fetchMenus() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await DioClient.dio.get("auth/top-chefs");
      final List data = response.data;
      chef = data.map((e) => ChefsModels.fromJson(e)).toList();
    } catch (e) {
      _error = "Error fetching menus: $e";
      chef = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
