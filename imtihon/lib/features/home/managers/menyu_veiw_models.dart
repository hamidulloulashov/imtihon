import 'package:flutter/material.dart';
import 'package:imtihon/core/client.dart';
import 'package:imtihon/data/models/home_page_model/menyu_models.dart';

class MenyuVeiwModels extends ChangeNotifier {
  int _selectedIndex = 0;
  List<MenyuModels> _menus = [];

  int get selectedIndex => _selectedIndex;
  List<MenyuModels> get menus => _menus;

  void selectMeal(int index) {
    _selectedIndex = index;
    notifyListeners();
  }

  Future<void> fetchMenus() async {
    try {
      final response = await DioClient.dio.get("admin/categories/list");
      final List data = response.data;
      _menus = data.map((e) => MenyuModels.fromJson(e)).toList();
      notifyListeners();
    } catch (e) {
      print("Error fetching menus: $e");
    }
  }
}
