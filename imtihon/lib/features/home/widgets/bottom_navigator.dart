import 'package:flutter/material.dart';
import 'package:imtihon/core/utils/theme/app_theme.dart';

class BottomNavigator extends StatefulWidget {
  const BottomNavigator({super.key});

  @override
  State<BottomNavigator> createState() => _BottomNavigatorState();
}

class _BottomNavigatorState extends State<BottomNavigator> {
  int selectedIndex = 0;

  final List<String> icons = [
    "assets/home.png",
    "assets/message.png",
    "assets/slinder.png",
    "assets/profile.png",
  ];
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 50, right: 50, bottom: 30),
      child: Container(
        width: 200,
        height: 56,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(28),
          color: AppColors.text,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: List.generate(icons.length, (index) {
            bool isSelected = index == selectedIndex;
            return GestureDetector(
              onTap: () {
                setState(() {
                  selectedIndex = index;
                });
              },
              child: ColorFiltered(
                colorFilter: isSelected
                    ? const ColorFilter.mode(AppColors.white, BlendMode.srcIn)
                    : const ColorFilter.mode(
                        AppColors.container,
                        BlendMode.srcIn,
                      ),
                child: Image.asset(icons[index], width: 25, height: 22),
              ),
            );
          }),
        ),
      ),
    );
  }
}
