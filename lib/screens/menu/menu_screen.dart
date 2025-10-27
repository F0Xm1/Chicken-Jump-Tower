import 'package:flutter/material.dart';
import 'package:test_task/navigation/app_routes.dart';
import 'package:test_task/widgets/custom_button.dart';
import 'package:test_task/widgets/game_background.dart';


class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    final buttonWidth = screenWidth * 0.6;
    final buttonHeight = buttonWidth * 0.4;

    return GameBackground(
      imagePath: 'assets/images/fire_wall3.png',
      child: Stack(
        children: [

          Positioned(
            top: 10,
            left: 20,
            child: CustomButton(
              imagePath: 'assets/images/back.png',
              width: screenWidth * 0.15,
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ),
          Center(
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'MENU',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 60,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 24),

                  CustomButton(
                    imagePath: 'assets/images/profile_button.png',
                    width: buttonWidth,
                    height: buttonHeight,
                    onPressed: () {
                      Navigator.pushNamed(context, AppRoutes.profile);
                    },
                  ),
                  const SizedBox(height: 12),

                  CustomButton(
                    imagePath: 'assets/images/settings_button.png',
                    width: buttonWidth,
                    height: buttonHeight,
                    onPressed: () {
                      Navigator.pushNamed(context, AppRoutes.settings);
                    },
                  ),
                  const SizedBox(height: 12),

                  CustomButton(
                    imagePath: 'assets/images/leaderboard_button.png',
                    width: buttonWidth,
                    height: buttonHeight,
                    onPressed: () {
                      Navigator.pushNamed(context, AppRoutes.leaderboard);
                    },
                  ),
                  const SizedBox(height: 12),

                  GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(context, AppRoutes.shop);
                    },
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Image.asset(
                          'assets/images/rectangle_1.png',
                          width: buttonWidth,
                          height: buttonHeight,
                          fit: BoxFit.contain,
                        ),
                        const Text(
                          'SHOP',
                          style: TextStyle(
                            fontFamily: 'RubikMonoOne',
                            color: Colors.white,
                            fontSize: 24,
                            letterSpacing: 2,
                            height: 1,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),

                  CustomButton(
                    imagePath: 'assets/images/privacy_policy_button.png',
                    width: buttonWidth,
                    height: buttonHeight,
                    onPressed: () {
                    },
                  ),
                  const SizedBox(height: 12),

                  CustomButton(
                    imagePath: 'assets/images/term_of_use_button.png',
                    width: buttonWidth,
                    height: buttonHeight,
                    onPressed: () {
                    },
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
