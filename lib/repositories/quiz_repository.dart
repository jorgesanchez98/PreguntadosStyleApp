import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/quiz_models.dart';

class QuizRepository {
  final SupabaseClient supabase = Supabase.instance.client;

  // ----------------------------
  // Fetch all categories
  // ----------------------------
  Future<List<CategoryModel>> getCategories() async {
    try {
      final List<dynamic> response = await supabase
          .from('categories')
          .select('id, name')
          .order('name', ascending: true);

      return response
          .map((c) => CategoryModel.fromJson(Map<String, dynamic>.from(c)))
          .toList();
    } catch (e) {
      throw Exception("Failed to fetch categories: $e");
    }
  }

  // ----------------------------
  // Fetch questions + nested answers for a category
  // ----------------------------
  Future<List<QuizQuestion>> getQuestionsByCategory(String categoryId) async {
    try {
      final List<dynamic> response = await supabase
          .from('questions')
          .select('id, text, answers(id, text, is_correct)')
          .eq('category_id', categoryId)
          .order('created_at', ascending: true);

      return response
          .map((q) => QuizQuestion.fromJson(Map<String, dynamic>.from(q)))
          .toList();
    } catch (e) {
      throw Exception("Failed to fetch questions: $e");
    }
  }
}
