import 'package:flutter/material.dart';
import 'package:imtihon/core/utils/theme/app_theme.dart';

class AppBarIcons extends StatelessWidget {
  const AppBarIcons({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 25, top: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Hi! Dianne",
                style: TextStyle(
                  color: AppColors.text,
                  fontSize: 25,
                  fontWeight: FontWeight.w400,
                ),
              ),
              Text(
                "What are you cooking today",
                style: TextStyle(
                  color: AppColors.white,
                  fontSize: 13,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ),
        SizedBox(width: 120),
        Container(
          width: 28,
          height: 28,
          decoration: BoxDecoration(
            color: AppColors.container,
            shape: BoxShape.circle,
          ),
          child: IconButton(
            padding: EdgeInsets.zero,
            icon: Image.asset("assets/notifaction.png", width: 12, height: 17),
            onPressed: () {},
          ),
        ),
        SizedBox(width: 8),
        Container(
          width: 28,
          height: 28,
          decoration: BoxDecoration(
            color: AppColors.container,
            shape: BoxShape.circle,
          ),
          child: IconButton(
            padding: EdgeInsets.zero,
            icon: Image.asset("assets/search.png", width: 18, height: 30),
            onPressed: () {},
          ),
        ),
      ],
    );
  }
}
