import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_task/cubits/leaderboard/leaderboard_cubit.dart';
import 'package:test_task/cubits/levels/levels_cubit.dart';
import 'package:test_task/cubits/profile/profile_cubit.dart';
import 'package:test_task/cubits/settings/settings_cubit.dart';
import 'package:test_task/cubits/shop/shop_cubit.dart';
import 'package:test_task/navigation/app_routes.dart';
import 'package:test_task/navigation/route_generator.dart';
import 'package:test_task/services/storage_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await StorageService.instance.init();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              ProfileCubit(StorageService.instance)..loadProfile(),
        ),
        BlocProvider(
          create: (context) =>
              SettingsCubit(StorageService.instance)..loadSettings(),
        ),
        BlocProvider(
          create: (context) =>
              LevelsCubit(StorageService.instance)..loadLevels(),
        ),
        BlocProvider(
          create: (context) =>
          LeaderboardCubit(StorageService.instance)..loadLeaderboard(),
        ),
        BlocProvider(
          create: (context) =>
          ShopCubit(StorageService.instance)..loadShopData(),
        ),
      ],
      child: MaterialApp(
        title: 'Chicken Game',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(useMaterial3: true),
        initialRoute: AppRoutes.loading,
        onGenerateRoute: RouteGenerator.generateRoute,
      ),
    );
  }
}
