// lib/models/quiz_models.dart
// Models used by the quiz and Home screen.

class QuizOption {
  final String id;
  final String text;
  final bool isCorrect;

  QuizOption({
    required this.id,
    required this.text,
    required this.isCorrect,
  });

  factory QuizOption.fromJson(Map<String, dynamic> json) {
    return QuizOption(
      id: (json['id'] ?? '') as String,
      text: (json['text'] ?? '') as String,
      isCorrect: (json['is_correct'] ?? false) as bool,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'text': text,
        'is_correct': isCorrect,
      };
}

class QuizQuestion {
  final String id;
  final String text;
  final List<QuizOption> options;

  // UI helpers that your QuizScreen mutates directly
  bool isLocked;
  QuizOption? selectedWiidgetOption;
  QuizOption correctAnswer;

  QuizQuestion({
    required this.id,
    required this.text,
    required this.options,
    required this.correctAnswer,
    this.isLocked = false,
    this.selectedWiidgetOption,
  });

  factory QuizQuestion.fromJson(Map<String, dynamic> json) {
    // Supabase returns nested answers as a list of maps under the `answers` key.
    final rawAnswers = (json['answers'] ?? <dynamic>[]) as List<dynamic>;
    final options = rawAnswers
        .map((a) => QuizOption.fromJson(Map<String, dynamic>.from(a)))
        .toList();

    // Ensure there's at least one option (defensive)
    if (options.isEmpty) {
      // create a placeholder option so UI won't crash
      final placeholder = QuizOption(id: '', text: 'No answers', isCorrect: false);
      return QuizQuestion(
        id: (json['id'] ?? '') as String,
        text: (json['text'] ?? '') as String,
        options: [placeholder],
        correctAnswer: placeholder,
      );
    }

    // Find the correct option (or fallback to first)
    QuizOption correct =
        options.firstWhere((o) => o.isCorrect, orElse: () => options.first);

    return QuizQuestion(
      id: (json['id'] ?? '') as String,
      text: (json['text'] ?? '') as String,
      options: options,
      correctAnswer: correct,
      isLocked: false,
      selectedWiidgetOption: null,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'text': text,
        'answers': options.map((o) => o.toJson()).toList(),
      };
}

class CategoryModel {
  final String id;
  final String name;

  CategoryModel({
    required this.id,
    required this.name,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: (json['id'] ?? '') as String,
      name: (json['name'] ?? '') as String,
    );
  }

  Map<String, dynamic> toJson() => {'id': id, 'name': name};
}
