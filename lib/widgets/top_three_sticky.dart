import 'package:flutter/material.dart';
import '../models/user_model.dart';
import 'leaderboard_tile.dart';

class TopThreeSticky extends StatelessWidget {
  final List<AppUser> users;

  const TopThreeSticky({super.key, required this.users});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.only(bottom: 6),
      child: Column(
        children: List.generate(
          users.length.clamp(0, 3),
          (i) => LeaderboardTile(
            user: users[i],
            rank: i + 1,
            isTop3: true,
          ),
        ),
      ),
    );
  }
}
