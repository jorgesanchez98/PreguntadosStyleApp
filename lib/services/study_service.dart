// /lib/services/study_service.dart
import 'package:supabase_flutter/supabase_flutter.dart';

class StudyService {
  final supabase = Supabase.instance.client;

  /// Fetches N random questions, each with its correct answer.
  Future<List<StudyFlashcard>> fetchRandomFlashcards({
    required String categoryId,
    int limit = 3,
  }) async {
    try {
      final response = await supabase.rpc(
        'get_random_questions_with_correct_answer',
        params: {
          'cat_id': categoryId,
          'limit_amount': limit,
        },
      );

      if (response == null) return [];

      return (response as List<dynamic>)
          .map((data) => StudyFlashcard.fromJson(data))
          .toList();

    } catch (e) {
      print("Error fetching random flashcards: $e");
      return [];
    }
  }
}

class StudyFlashcard {
  final String questionId;
  final String questionText;
  final String answerText;

  StudyFlashcard({
    required this.questionId,
    required this.questionText,
    required this.answerText,
  });

  factory StudyFlashcard.fromJson(Map<String, dynamic> json) {
    return StudyFlashcard(
      questionId: json['question_id'],
      questionText: json['question_text'],
      answerText: json['answer_text'],
    );
  }
}
