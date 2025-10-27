import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_task/cubits/leaderboard/leaderboard_cubit.dart';
import 'package:test_task/cubits/leaderboard/leaderboard_state.dart';
import 'package:test_task/cubits/profile/profile_cubit.dart';
import 'package:test_task/cubits/profile/profile_state.dart';
import 'package:test_task/screens/leaderboard/widgets/leaderboard_item.dart';
import 'package:test_task/widgets/custom_button.dart';
import 'package:test_task/widgets/game_background.dart';

class LeaderboardScreen extends StatelessWidget {
  const LeaderboardScreen({super.key});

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

          const Positioned(
            top: 100,
            left: 0,
            right: 0,
            child: Center(
              child: Text(
                'LEADERBOARD',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 32,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 2,
                ),
              ),
            ),
          ),
          Positioned.fill(
            top: 180,
            bottom: 20,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: BlocBuilder<ProfileCubit, ProfileState>(
                builder: (context, profileState) {
                  final currentUsername = profileState.username;

                  return BlocBuilder<LeaderboardCubit, LeaderboardState>(
                    builder: (context, leaderboardState) {
                      if (leaderboardState.isLoading) {
                        return const Center(
                          child: CircularProgressIndicator(color: Colors.white),
                        );
                      }

                      if (leaderboardState.scores.isEmpty) {
                        return const Center(
                          child: Text(
                            'No scores yet!',
                            style: TextStyle(color: Colors.white, fontSize: 18),
                          ),
                        );
                      }

                      return ListView.builder(
                        itemCount: leaderboardState.scores.length,
                        itemBuilder: (context, index) {
                          final scoreEntry = leaderboardState.scores[index];
                          final isCurrentUser =
                              scoreEntry.username == currentUsername;

                          return LeaderboardItem(
                            entry: scoreEntry,
                            isCurrentUser: isCurrentUser,
                          );
                        },
                      );
                    },
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
