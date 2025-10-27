import 'package:flutter/material.dart';

class GameBackground extends StatelessWidget {
  const GameBackground({required this.child, required this.imagePath, super.key,
  });

  final Widget child;
  final String imagePath;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: DecoratedBox(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(imagePath),
            fit: BoxFit.cover,
          ),
        ),
        child: SafeArea(
          child: child,
        ),
      ),
    );
  }
}
