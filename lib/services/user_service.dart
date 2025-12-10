// /lib/services/user_service.dart
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/user_model.dart';   // now contains AppUser

class UserService {
  final supabase = Supabase.instance.client;

  Future<int?> addScore(int score) async {
    final user = supabase.auth.currentUser;
    if (user == null) return null;

    try {
      final result = await supabase.rpc(
        'increment_score',
        params: {'user_id': user.id, 'add_score': score},
      );

      if (result is int) return result;
      if (result is BigInt) return result.toInt();
      return null;

    } catch (e) {
      print('Error in addScore: $e');
      return null;
    }
  }

  Future<int> getTotalScore() async {
    final user = supabase.auth.currentUser;
    if (user == null) return 0;

    try {
      final data = await supabase
          .from('users')
          .select('total_score')
          .eq('id', user.id)
          .single();

      final raw = data['total_score'];

      if (raw is int) return raw;
      if (raw is BigInt) return raw.toInt();
      if (raw is String) return int.tryParse(raw) ?? 0;

      return 0;

    } catch (e) {
      print('Error in getTotalScore: $e');
      return 0;
    }
  }

  Future<AppUser?> getUserProfile() async {
    final current = supabase.auth.currentUser;
    if (current == null) return null;

    try {
      final data = await supabase
          .from('users')
          .select(
            'id, username, name, is_active, is_admin, created_at, total_score, awards_id',
          )
          .eq('id', current.id)
          .single();

      if (data == null) return null;

      return AppUser.fromJson(Map<String, dynamic>.from(data));

    } catch (e) {
      print('Error in getUserProfile: $e');
      return null;
    }
  }
  
  Future<List<AppUser>> getLeaderboard() async {
    try {
      final data = await supabase
          .from('users')
          .select('id, username, name, total_score')
          .order('total_score', ascending: false);

      return (data as List<dynamic>)
          .map((e) => AppUser.fromJson(Map<String, dynamic>.from(e)))
          .toList();
    } catch (e) {
      print('Error loading leaderboard: $e');
      return [];
    }
  }
}

