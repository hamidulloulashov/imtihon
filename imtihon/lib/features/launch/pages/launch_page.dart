import 'package:flutter/material.dart';
import 'package:imtihon/core/utils/theme/app_theme.dart';
import 'package:imtihon/features/home/pages/home_page.dart';

class LaunchPage extends StatefulWidget {
  const LaunchPage({super.key});
  @override
  State<LaunchPage> createState() => _LaunchPageState();
}

class _LaunchPageState extends State<LaunchPage> {
  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => HomePage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.launch,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Container(
              width: 153,
              height: 153,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(76.5),
                color: AppColors.white,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset("assets/knef.png", width: 16, height: 92),
                  SizedBox(width: 5),
                  Image.asset("assets/fork.png", width: 19, height: 90),
                ],
              ),
            ),
          ),
          Text(
            "DishDash",
            style: TextStyle(
              color: AppColors.white,
              fontSize: 50,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
