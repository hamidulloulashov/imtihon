import 'package:flutter/material.dart';
import 'package:imtihon/core/utils/theme/app_theme.dart';
import 'package:imtihon/features/home/managers/menyu_veiw_models.dart';
import 'package:imtihon/features/home/widgets/app_bar_icons_widgdet.dart';
import 'package:imtihon/features/home/widgets/bottom_navigator.dart';
import 'package:imtihon/features/home/widgets/category_widget.dart';
import 'package:imtihon/features/home/widgets/chef_widget.dart';
import 'package:imtihon/features/home/widgets/recently_widget.dart';
import 'package:imtihon/features/home/widgets/recipe_widget.dart';
import 'package:imtihon/features/home/widgets/trending_widgte.dart';
import 'package:provider/provider.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => MenyuVeiwModels()..fetchMenus(),
      child: Scaffold(
        backgroundColor: AppColors.primary,
        body: Padding(
          padding: const EdgeInsets.only(top: 20),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppBarIcons(),
                CategoryWidget(),
                TrendingWidget(),
                SizedBox(height: 20),
                RecipeisWidget(),
                SizedBox(height: 20),
                ChefWidget(),
                RecentlyWidget(),
              ],
            ),
          ),
        ),
        bottomNavigationBar: const BottomNavigator(),
      ),
    );
  }
}
