// /lib/models/user_model.dart
class AppUser {
  final String id;
  final String username;
  final String? name;
  final bool? isActive;
  final bool? isAdmin;
  final DateTime? createdAt;
  final int totalScore;
  final String? awardsId;

  AppUser({
    required this.id,
    required this.username,
    this.name,
    this.isActive,
    this.isAdmin,
    this.createdAt,
    required this.totalScore,
    this.awardsId,
  });

  factory AppUser.fromJson(Map<String, dynamic> json) {
    int parsedTotalScore = 0;
    final rawScore = json['total_score'];

    if (rawScore is int) {
      parsedTotalScore = rawScore;
    } else if (rawScore is BigInt) {
      parsedTotalScore = rawScore.toInt();
    } else if (rawScore is String) {
      parsedTotalScore = int.tryParse(rawScore) ?? 0;
    }

    DateTime? created;
    final rawCreated = json['created_at'];
    if (rawCreated is String) {
      created = DateTime.tryParse(rawCreated);
    } else if (rawCreated is DateTime) {
      created = rawCreated;
    }

    return AppUser(
      id: json['id'],
      username: json['username'],
      name: json['name'],
      isActive: json['is_active'],
      isAdmin: json['is_admin'],
      createdAt: created,
      totalScore: parsedTotalScore,
      awardsId: json['awards_id'],
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'username': username,
        'name': name,
        'is_active': isActive,
        'is_admin': isAdmin,
        'created_at': createdAt?.toIso8601String(),
        'total_score': totalScore,
        'awards_id': awardsId,
      };
}
