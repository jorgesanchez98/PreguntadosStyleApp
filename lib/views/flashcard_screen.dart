// /lib/views/flashcard_screen.dart
import 'package:appinio_swiper/appinio_swiper.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../services/study_service.dart';
import '../widgets/flash_card_widget.dart';

class NewCard extends StatefulWidget {
  final String topicName;
  final String categoryId; // NEW: use category id instead of hardcoded list

  const NewCard({
    super.key,
    required this.topicName,
    required this.categoryId,
  });

  @override
  State<NewCard> createState() => _NewCardState();
}

class _NewCardState extends State<NewCard> {
  final AppinioSwiperController controller = AppinioSwiperController();
  final StudyService studyService = StudyService();

  late Future<List<StudyFlashcard>> futureCards;

  @override
  void initState() {
    super.initState();
    futureCards = studyService.fetchRandomFlashcards(
      categoryId: widget.categoryId,
      limit: 3,
    );
  }

  @override
  Widget build(BuildContext context) {
    const Color bgColor3 = Color(0xFF5170FD);
    const Color cardColor = Color(0xFF4993FA);

    return Scaffold(
      backgroundColor: bgColor3,
      body: SafeArea(
        child: FutureBuilder<List<StudyFlashcard>>(
          future: futureCards,
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return const Center(
                child: CircularProgressIndicator(color: Colors.white),
              );
            }

            final cards = snapshot.data!;
            if (cards.isEmpty) {
              return const Center(
                child: Text(
                  "No flashcards available",
                  style: TextStyle(color: Colors.white, fontSize: 20),
                ),
              );
            }

            return Column(
              children: [
                Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(CupertinoIcons.clear, color: Colors.white),
                    ),
                    Text(
                      widget.topicName,
                      style: const TextStyle(color: Colors.white, fontSize: 20),
                    ),
                  ],
                ),

                Expanded(
                  child: AppinioSwiper(
                    padding: const EdgeInsets.all(10),
                    loop: true,
                    backgroundCardsCount: 3,
                    swipeOptions: const AppinioSwipeOptions.all(),
                    unlimitedUnswipe: true,
                    controller: controller,
                    onSwipe: (i, d) {},
                    onEnd: () {},
                    cardsCount: cards.length,
                    cardsBuilder: (_, index) {
                      final card = cards[index];
                      return FlipCardsWidget(
                        bgColor: cardColor,
                        currentIndex: index + 1,
                        cardsLenght: cards.length,
                        question: card.questionText,
                        answer: card.answerText,
                        currentTopic: widget.topicName,
                      );
                    },
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
