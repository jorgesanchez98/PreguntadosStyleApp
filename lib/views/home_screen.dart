// lib/views/home_screen.dart
import 'package:flutter/material.dart';
import 'dart:math';

import 'package:supabase_flutter/supabase_flutter.dart';
import '../repositories/quiz_repository.dart';
import '../models/quiz_models.dart';
import './quiz_screen.dart';
import '../auth/login_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final QuizRepository repo = QuizRepository();
  late Future<List<CategoryModel>> _categoriesFuture;

  @override
  void initState() {
    super.initState();
    _categoriesFuture = repo.getCategories();
  }

  @override
  Widget build(BuildContext context) {
    const Color bgColor = Color(0xFF5170FD);
    const Color bgColor3 = Color(0x00000000);

    return Scaffold(
      appBar: AppBar(
        title: const Text('CFE Quiz'),
      ),
      backgroundColor: bgColor3,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(top: 8, left: 12, right: 12),
          child: FutureBuilder<List<CategoryModel>>(
            future: _categoriesFuture,
            builder: (context, snap) {
              if (snap.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }

              if (snap.hasError) {
                return Center(child: Text('Error: ${snap.error}'));
              }

              final categories = snap.data ?? [];

              if (categories.isEmpty) {
                return const Center(child: Text('No categories found'));
              }

              // Grid with 2 columns — visually similar to old Home screen
              return GridView.builder(
                padding: const EdgeInsets.symmetric(vertical: 8),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 0.85,
                ),
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  final c = categories[index];
                  return CategoryCard(
                    name: c.name,
                    onTap: () async {
                      // fetch questions for this category
                      final questions = await repo.getQuestionsByCategory(c.id);

                      // Build optionsList exactly as your QuizScreen expects:
                      // a list of list-of-options (QuizOption objects)
                      final optionsList = questions.map((q) => q.options).toList();

                      // Navigate to your existing QuizScreen
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => QuizScreen(
                            questionlenght: questions,
                            optionsList: optionsList,
                            topicType: c.name,
                          ),
                        ),
                      );
                    },
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}

class CategoryCard extends StatelessWidget {
  final String name;
  final VoidCallback onTap;

  const CategoryCard({super.key, required this.name, required this.onTap});

  @override
  Widget build(BuildContext context) {
    const Color bgColor = Color(0xFF5170FD);
    return GestureDetector(
      onTap: onTap,
      child: Card(
        color: bgColor,
        elevation: 10,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Text(
              name,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                    fontSize: 18,
                    color: Colors.white,
                    fontWeight: FontWeight.w400,
                  ),
            ),
          ),
        ),
      ),
    );
  }
}
