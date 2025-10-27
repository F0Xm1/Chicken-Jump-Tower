
import 'package:flutter/material.dart';
import 'package:test_task/models/score_entry.dart';

class LeaderboardItem extends StatelessWidget {
  const LeaderboardItem({
    required this.entry, required this.isCurrentUser, super.key,

  });

  final ScoreEntry entry;
  final bool isCurrentUser;

  @override
  Widget build(BuildContext context) {
    final backgroundColor = isCurrentUser
        ? Colors.yellow.withValues(alpha: 0.3)
        : const Color(0xFFE676D3);

    final borderColor = isCurrentUser
        ? Colors.yellow
        : Colors.white.withAlpha(75);

    final String iconPath = entry.avatarPath ?? 'assets/images/rectangle_3.png';

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: borderColor,
          width: isCurrentUser ? 2.0 : 1.0,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.3),
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          Image.asset(
            iconPath,
            width: 40,
            height: 40,
            fit: BoxFit.contain,
            errorBuilder: (context, error, stackTrace) {
              return Image.asset(
                'assets/images/rectangle_3.png',
                width: 40,
                height: 40,
                fit: BoxFit.contain,
              );
            },
          ),
          const SizedBox(width: 16),

          Expanded(
            child: Text(
              entry.username,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(width: 16),
          Text(
            entry.score.toString(),
            style: const TextStyle(
              color: Colors.yellow,
              fontSize: 20,
              fontWeight: FontWeight.w900,
            ),
          ),
        ],
      ),
    );
  }
}
