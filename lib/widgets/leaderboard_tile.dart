import 'package:flutter/material.dart';
import '../models/user_model.dart';

class LeaderboardTile extends StatelessWidget {
  final AppUser user;
  final int rank;
  final bool isTop3;

  const LeaderboardTile({
    super.key,
    required this.user,
    required this.rank,
    required this.isTop3,
  });

  Color _rankColor(int rank) {
    if (rank == 1) return const Color(0xFFFFD700); // Gold
    if (rank == 2) return const Color(0xFFC0C0C0); // Silver
    if (rank == 3) return const Color(0xFFCD7F32); // Bronze
    return Colors.blue;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
      decoration: BoxDecoration(
        color: isTop3 ? Colors.white : Colors.grey.shade200,
        borderRadius: BorderRadius.circular(12),
        boxShadow: isTop3
            ? [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 6,
                )
              ]
            : [],
      ),
      child: Row(
        children: [
          // Rank circle
          CircleAvatar(
            radius: 18,
            backgroundColor: _rankColor(rank),
            child: Text(
              "$rank",
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(width: 14),

          // User info (name + username)
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                user.name ?? "Sin nombre",
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                "@${user.username}",
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey.shade600,
                ),
              ),
            ],
          ),

          const Spacer(),

          // Score (large, colored)
          Text(
            user.totalScore.toString(),
            style: const TextStyle(
              fontSize: 20,
              color: Color(0xFF2C7BE5),
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
