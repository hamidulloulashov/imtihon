import 'package:flutter/material.dart';
import 'package:imtihon/core/client.dart';
import 'package:imtihon/data/models/home_page_model/resently_models.dart';

class RecentlyViewModels extends ChangeNotifier {
  int _selectedIndex = 0;
  bool _isLoading = false;
  String? _error;
  List<ResentlyModels> resently = [];

  int get selectedIndex => _selectedIndex;
  bool get isLoading => _isLoading;
  String? get error => _error;
  List<ResentlyModels> get recipes => resently;
  void selectMeal(int index) {
    _selectedIndex = index;
    notifyListeners();
  }

  Future<void> fetchMenus() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await DioClient.dio.get("recipes/list?Page=2&Limit=2");
      final data = response.data;

      if (data is List) {
        resently = data.map((e) => ResentlyModels.fromJson(e)).toList();
      } else {
        resently = [];
        _error =
            "No recipes found or data format error. Response data type: ${data.runtimeType}";
      }
    } catch (e) {
      _error = "Error fetching menus: $e";
      resently = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
