import 'package:flutter/material.dart';

class ShopItemTile extends StatelessWidget {
  const ShopItemTile({
    required this.avatarPath,
    required this.price,
    required this.isOwned,
    required this.isSelected,
    required this.canAfford,
    required this.onTap,
    super.key,
  });

  final String avatarPath;
  final int price;
  final bool isOwned;
  final bool isSelected;
  final bool canAfford;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    const String tileBg = 'assets/images/rectangle_3.png';

    Widget? overlayWidget;
    if (isSelected) {
      overlayWidget = const Icon(
        Icons.check_circle,
        color: Colors.greenAccent,
        size: 40,
        shadows: [Shadow(blurRadius: 10)],
      );
    } else if (isOwned) {
      overlayWidget = const Icon(
        Icons.check_circle_outline,
        color: Colors.white70,
        size: 30,
      );
    } else {
      overlayWidget = Opacity(
        opacity: canAfford ? 1.0 : 0.5,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: Colors.black.withValues(alpha: 0.6),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            '$price',
            style: const TextStyle(
              color: Colors.yellow,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
        ),
      );
    }

    return GestureDetector(
      onTap: onTap,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Image.asset(
            tileBg,
            fit: BoxFit.contain,
            color: (isOwned || canAfford)
                ? null
                : Colors.black.withValues(alpha: 0.6),
            colorBlendMode: (isOwned || canAfford) ? null : BlendMode.darken,
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Image.asset(avatarPath, fit: BoxFit.contain),
          ),
          Positioned(bottom: 10, child: overlayWidget),
        ],
      ),
    );
  }
}
