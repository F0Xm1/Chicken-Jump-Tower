import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_task/cubits/shop/shop_cubit.dart';
import 'package:test_task/cubits/shop/shop_state.dart';
import 'package:test_task/screens/shop/widgets/shop_item_tile.dart';
import 'package:test_task/widgets/custom_button.dart';
import 'package:test_task/widgets/game_background.dart';

class ShopInventoryItem {
  final String name;
  final String path;
  final int price;

  const ShopInventoryItem({
    required this.name,
    required this.path,
    required this.price,
  });
}

final List<ShopInventoryItem> gameAvatars = [
  const ShopInventoryItem(
    name: 'Classic Chicken',
    path: 'assets/images/chicken.png',
    price: 0,
  ),
  const ShopInventoryItem(
    name: 'Blue Egg',
    path: 'assets/images/egg_1.png',
    price: 100,
  ),
  const ShopInventoryItem(
    name: 'Red Egg',
    path: 'assets/images/egg_2.png',
    price: 150,
  ),
  const ShopInventoryItem(
    name: 'Green Egg',
    path: 'assets/images/egg_3.png',
    price: 200,
  ),
  const ShopInventoryItem(
    name: 'Gold Egg',
    path: 'assets/images/egg_4.png',
    price: 500,
  ),
];

class ShopScreen extends StatelessWidget {
  const ShopScreen({super.key});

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
              builder: (context, state) {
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
                        '${state.coinBalance}',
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
                horizontal: 30,
                vertical: 100,
              ),
              child: Column(
                children: [
                  const Text(
                    'SHOP',
                    style: TextStyle(
                      fontFamily: 'RubikMonoOne',
                      color: Colors.white,
                      fontSize: 30,
                      fontWeight: FontWeight.w400,
                      letterSpacing: 2,
                      height: 1,
                    ),
                  ),
                  const SizedBox(height: 30),
                  Expanded(
                    child: BlocBuilder<ShopCubit, ShopState>(
                      builder: (context, state) {
                        return GridView.builder(
                          padding: const EdgeInsets.only(top: 20),
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 3,
                                crossAxisSpacing: 16,
                                mainAxisSpacing: 16,
                              ),
                          itemCount: gameAvatars.length,
                          itemBuilder: (context, index) {
                            final item = gameAvatars[index];

                            final isOwned = state.purchasedAvatarPaths.contains(
                              item.path,
                            );
                            final isSelected =
                                state.selectedAvatarPath == item.path;
                            final canAfford = state.coinBalance >= item.price;

                            return ShopItemTile(
                              avatarPath: item.path,
                              price: item.price,
                              isOwned: isOwned,
                              isSelected: isSelected,
                              canAfford: canAfford,
                              onTap: () {
                                if (isOwned) {
                                  context.read<ShopCubit>().selectAvatar(
                                    item.path,
                                  );
                                } else if (canAfford) {
                                  context.read<ShopCubit>().buyAvatar(
                                    item.path,
                                    item.price,
                                  );
                                }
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
