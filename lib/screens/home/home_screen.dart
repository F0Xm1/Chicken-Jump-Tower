import 'package:flutter/material.dart';
import 'package:test_task/navigation/app_routes.dart';
import 'package:test_task/widgets/custom_button.dart';
import 'package:test_task/widgets/game_background.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return GameBackground(
      imagePath: 'assets/images/fire_wall3.png',


      child: Stack(
        children: [
          Positioned(
            top: 10,
            left: 20,
            child: CustomButton(
              imagePath: 'assets/images/info.png',
              width: screenWidth * 0.15,
              onPressed: () {
                Navigator.pushNamed(context, AppRoutes.howToPlay);
              },
            ),
          ),
          Positioned(
            top: 10,
            right: 20,
            child: CustomButton(
              imagePath: 'assets/images/menu.png',
              width: screenWidth * 0.15,
              onPressed: () {
                Navigator.pushNamed(context, AppRoutes.menu);
              },
            ),
          ),

          Align(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  'assets/images/cock.png',
                  height: screenHeight * 0.6,
                ),
                CustomButton(
                  imagePath: 'assets/images/play.png',
                  width: screenWidth * 0.7,
                  onPressed: () {
                    Navigator.pushNamed(context, AppRoutes.levels);
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
