import 'package:flutter/material.dart';

class LevelTile extends StatelessWidget {
  const LevelTile({
    required this.level,
    required this.onTap,
    required this.isLocked,
    super.key,
  });

  final int level;
  final bool isLocked;
  final VoidCallback onTap;
  static const String tileBg = 'assets/images/rectangle_3.png';
  static const List<double> _greyScaleMatrix = <double>[
    0.2126, 0.7152, 0.0722, 0, 0,
    0.2126, 0.7152, 0.0722, 0, 0,
    0.2126, 0.7152, 0.0722, 0, 0,
    0, 0, 0, 1, 0,
  ];


  @override
  Widget build(BuildContext context) {
    Widget imageWidget = Image.asset(tileBg, fit: BoxFit.contain);

    if (isLocked) {
      imageWidget = ColorFiltered(
        colorFilter: const ColorFilter.matrix(_greyScaleMatrix),
        child: imageWidget,
      );

      imageWidget = Stack(
        fit: StackFit.passthrough,
        children: [
          imageWidget,
          ClipRRect(
            borderRadius: const BorderRadius.all(Radius.circular(20)),
            child: ColoredBox(color: Colors.black.withValues(alpha: 0.45)),
          ),
        ],
      );
    } else {
      imageWidget = Center(child: imageWidget);
    }

    final textStyle = TextStyle(
      color: Colors.white.withValues(alpha: isLocked ? 0.7 : 1),
      fontSize: 28,
      fontWeight: FontWeight.bold,
      shadows: isLocked
          ? null
          : const [
              Shadow(
                color: Colors.black45,
                blurRadius: 4,
                offset: Offset(2, 2),
              ),
            ],
    );

    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: isLocked ? null : onTap,
      child: Stack(
        alignment: Alignment.center,
        children: [
          imageWidget,
          Text('$level', style: textStyle),
        ],
      ),
    );
  }
}
