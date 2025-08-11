import 'package:flutter/material.dart';
import 'package:imtihon/core/client.dart';
import 'package:imtihon/data/models/home_page_model/recepi_models.dart';

class RecipeViewModel extends ChangeNotifier {
  int _selectedIndex = 0;
  bool _isLoading = false;
  String? _error;
  List<RecepiModels> _yourRecipes = [];

  int get selectedIndex => _selectedIndex;
  bool get isLoading => _isLoading;
  String? get error => _error;
  List<RecepiModels> get recipes => _yourRecipes;

  get resently => null;
  void selectMeal(int index) {
    _selectedIndex = index;
    notifyListeners();
  }

  Future<void> fetchMenus() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await DioClient.dio.get("recipes/list?Limit=2");
      final data = response.data;

      if (data is List) {
        _yourRecipes = data.map((e) => RecepiModels.fromJson(e)).toList();
      } else {
        _yourRecipes = [];
        _error =
            "No recipes found or data format error. Response data type: ${data.runtimeType}";
      }
    } catch (e) {
      _error = "Error fetching menus: $e";
      _yourRecipes = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
