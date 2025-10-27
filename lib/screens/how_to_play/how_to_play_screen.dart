import 'package:flutter/material.dart';
import 'package:test_task/widgets/custom_button.dart';
import 'package:test_task/widgets/game_background.dart';

class HowToPlayScreen extends StatelessWidget {
  const HowToPlayScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return GameBackground(
      imagePath: 'assets/images/fire_wall3.png',
      child: Stack(
        children: [
          Positioned(
            top: 20,
            left: 20,
            child: CustomButton(
              imagePath: 'assets/images/back.png',
              width: screenWidth * 0.15,
              onPressed: () => Navigator.pop(context),
            ),
          ),
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  vertical: 30,
                  horizontal: 20,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFF7A1E7B).withAlpha(200),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: Colors.white.withAlpha(75),
                    width: 2,
                  ),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text(
                        'HOW TO PLAY',
                        style: TextStyle(
                          fontFamily: 'RubikMonoOne',
                          color: Colors.white,
                          fontSize: 30,
                          fontWeight: FontWeight.w400,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 30),
                      const Text(
                        'Goal: Jump up the tower using the platforms!\n\n'
                        'Jumping: The chicken jumps AUTOMATICALLY.\n\n'
                        'Controls: Swipe LEFT or RIGHT on the screen to move '
                        'the chicken.\n\n'
                        'Collect: Grab EGGS on the platforms - they give '
                        'you points and coins!\n\n'
                        'Danger: Don\'t fall down! Missing a platform '
                        'means game over.\n\n'
                        'Shop: Use coins (from eggs) to buy new '
                        'skins in the Shop.\n\n'
                        'Win: Reach the finish platform at the top '
                        'to complete the level.',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          height: 1.4,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 30),
                      GestureDetector(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            Image.asset(
                              'assets/images/rectangle.png',
                              width: screenWidth * 0.6,
                              fit: BoxFit.contain,
                            ),
                            const Text(
                              'OK',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 28,
                                fontWeight: FontWeight.w900,
                                letterSpacing: 1.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
