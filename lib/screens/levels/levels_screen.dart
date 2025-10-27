import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_task/cubits/levels/levels_cubit.dart';
import 'package:test_task/cubits/levels/levels_state.dart';
import 'package:test_task/cubits/shop/shop_cubit.dart';
import 'package:test_task/cubits/shop/shop_state.dart';
import 'package:test_task/navigation/app_routes.dart';
import 'package:test_task/widgets/custom_button.dart';
import 'package:test_task/widgets/game_background.dart';
import 'package:test_task/widgets/level_tile.dart';

class LevelsScreen extends StatelessWidget {
  const LevelsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return GameBackground(
      imagePath: 'assets/images/fire_wall1.png',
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
          Positioned(
            top: 30,
            right: 30,
            child: BlocBuilder<ShopCubit, ShopState>(
              builder: (context, shopState) {
                return Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF17B24),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        '${shopState.coinBalance}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Image.asset(
                        'assets/images/coin.png',
                        width: 28,
                        height: 28,
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 40,
                vertical: 100,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'CHANGE LEVEL',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 30,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 2,
                    ),
                  ),
                  const SizedBox(height: 30),
                  Expanded(
                    child: BlocBuilder<LevelsCubit, LevelsState>(
                      builder: (context, levelsState) {
                        return GridView.builder(
                          padding: const EdgeInsets.only(top: 20),
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 3,
                                crossAxisSpacing: 20,
                                mainAxisSpacing: 20,
                              ),
                          itemCount: 9,
                          itemBuilder: (context, index) {
                            final levelNum = index + 1;
                            final isLocked =
                                levelNum > levelsState.highestLevelUnlocked;

                            return LevelTile(
                              level: levelNum,
                              isLocked: isLocked,
                              onTap: () {
                                Navigator.pushNamedAndRemoveUntil(
                                  context,
                                  AppRoutes.game,
                                  (route) =>
                                      route.settings.name == AppRoutes.home,
                                  arguments: levelNum,
                                );
                              },
                            );
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
