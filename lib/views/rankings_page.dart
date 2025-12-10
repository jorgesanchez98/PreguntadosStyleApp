import 'package:flutter/material.dart';
import '../services/user_service.dart';
import '../models/user_model.dart';
import '../widgets/leaderboard_tile.dart';
import '../widgets/top_three_sticky.dart';

class RankingsPage extends StatefulWidget {
  const RankingsPage({super.key});

  @override
  State<RankingsPage> createState() => _RankingsPageState();
}

class _RankingsPageState extends State<RankingsPage> {
  final UserService userService = UserService();
  List<AppUser> allUsers = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    final users = await userService.getLeaderboard();
    setState(() {
      allUsers = users;
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return const Center(child: CircularProgressIndicator());
    }

    final top3 = allUsers.take(3).toList();
    final rest = allUsers.length > 3 ? allUsers.sublist(3) : [];

    return SafeArea(
      child: Column(
        children: [
          if (top3.isNotEmpty) TopThreeSticky(users: top3),

          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.only(top: 4),
              itemCount: rest.length,
              itemBuilder: (context, index) {
                final rank = index + 4; // Because top3 already used
                return LeaderboardTile(
                  user: rest[index],
                  rank: rank,
                  isTop3: false,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
