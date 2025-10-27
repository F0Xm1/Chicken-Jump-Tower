import 'package:flutter/material.dart';
import 'package:test_task/navigation/app_routes.dart';
import 'package:test_task/screens/game/game_screen.dart';
import 'package:test_task/screens/home/home_screen.dart';
import 'package:test_task/screens/how_to_play/how_to_play_screen.dart';
import 'package:test_task/screens/leaderboard/leaderboard_screen.dart';
import 'package:test_task/screens/levels/levels_screen.dart';
import 'package:test_task/screens/loading/loading_screen.dart';
import 'package:test_task/screens/menu/menu_screen.dart';
import 'package:test_task/screens/profile/profile_screen.dart';
import 'package:test_task/screens/settings/settings_screen.dart';
import 'package:test_task/screens/shop/shop_screen.dart';

class RouteGenerator {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.loading:
        return MaterialPageRoute(builder: (_) => const LoadingScreen());

      case AppRoutes.home:
        return MaterialPageRoute(builder: (_) => const HomeScreen());

      case AppRoutes.menu:
        return MaterialPageRoute(builder: (_) => const MenuScreen());

      case AppRoutes.profile:
        return MaterialPageRoute(builder: (_) => const ProfileScreen());

      case AppRoutes.settings:
        return MaterialPageRoute(builder: (_) => const SettingsScreen());

      case AppRoutes.levels:
        return MaterialPageRoute(builder: (_) => const LevelsScreen());

      case AppRoutes.leaderboard:
        return MaterialPageRoute(builder: (_) => const LeaderboardScreen());

      case AppRoutes.shop:
        return MaterialPageRoute(builder: (_) => const ShopScreen());

      case AppRoutes.howToPlay:
        return MaterialPageRoute(builder: (_) => const HowToPlayScreen());

      case AppRoutes.game:
        if (settings.arguments is int) {
          final level = settings.arguments as int;
          return MaterialPageRoute(builder: (_) => GameScreen(level: level));
        }
        return _errorRoute('Game route requires an integer level argument');

      default:
        return _errorRoute(settings.name);
    }
  }

  static Route<dynamic> _errorRoute(String? routeName) {
    return MaterialPageRoute(
      builder: (_) => Scaffold(
        appBar: AppBar(title: const Text('Помилка')),
        body: Center(
          child: Text(
            'ПОМИЛКА: Роут "$routeName" не знайдено.',
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
