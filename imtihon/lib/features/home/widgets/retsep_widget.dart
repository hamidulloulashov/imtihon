import 'package:flutter/material.dart';
import 'package:imtihon/core/utils/theme/app_theme.dart';
import 'package:imtihon/features/home/managers/menyu_veiw_models.dart';
import 'package:provider/provider.dart';

class RetsepWidget extends StatelessWidget {
  final List<String> meals;
  final Color selectedColor;
  final Color unselectedColor;
  final TextStyle selectedTextStyle;
  final TextStyle unselectedTextStyle;

  const RetsepWidget({
    super.key,
    required this.meals,
    this.selectedColor = AppColors.text,
    this.unselectedColor = AppColors.container,
    this.selectedTextStyle = const TextStyle(color: Colors.white),
    this.unselectedTextStyle = const TextStyle(color: AppColors.text),
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<MenyuVeiwModels>(
      builder: (context, vm, _) {
        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: List.generate(meals.length, (index) {
              final isSelected = index == vm.selectedIndex;
              return GestureDetector(
                onTap: () => vm.selectMeal(index),
                child: Container(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 4,
                    vertical: 8,
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected ? selectedColor : unselectedColor,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    meals[index],
                    style: isSelected ? selectedTextStyle : unselectedTextStyle,
                  ),
                ),
              );
            }),
          ),
        );
      },
    );
  }
}
