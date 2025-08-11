import 'package:flutter/material.dart';
import 'package:imtihon/core/utils/theme/app_theme.dart';
import 'package:imtihon/features/home/managers/menyu_veiw_models.dart';
import 'package:imtihon/features/home/widgets/retsep_widget.dart';
import 'package:provider/provider.dart';

class CategoryWidget extends StatelessWidget {
  const CategoryWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<MenyuVeiwModels>(
      builder: (context, vm, _) {
        if (vm.menus.isEmpty) {
          return const Padding(
            padding: EdgeInsets.all(20),
            child: CircularProgressIndicator(),
          );
        }
        return Padding(
          padding: const EdgeInsets.only(left: 15),
          child: RetsepWidget(
            meals: vm.menus.map((m) => m.title).toList(),
            selectedColor: AppColors.text,
            unselectedColor: AppColors.primary,
            selectedTextStyle: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
            unselectedTextStyle: const TextStyle(color: AppColors.text),
          ),
        );
      },
    );
  }
}
