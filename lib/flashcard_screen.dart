import 'package:flutter/material.dart';

import '../app_colors.dart';
import 'ai_service.dart';
import 'flashcard_model.dart';
import 'flashcard_widget.dart';

class FlashcardScreen extends StatefulWidget {
  final String note;

  const FlashcardScreen({
    super.key,
    required this.note,
  });

  @override
  State<FlashcardScreen> createState() => _FlashcardScreenState();
}

class _FlashcardScreenState extends State<FlashcardScreen> {
  final AIService aiService = AIService();

  List<FlashcardModel> flashcards = [];

  bool isLoading = true;

  bool showFront = true;

  int currentIndex = 0;

  @override
  void initState() {
    super.initState();
    loadFlashcards();
  }

  Future<void> loadFlashcards() async {
    try {
      final json = await aiService.generateFlashcardsJson(widget.note);

      flashcards = json
          .map<FlashcardModel>(
            (e) => FlashcardModel.fromJson(e),
          )
          .toList();
    } catch (e) {
      debugPrint(e.toString());
    }

    if (!mounted) return;

    setState(() {
      isLoading = false;
    });
  }

  void nextCard() {
    if (currentIndex < flashcards.length - 1) {
      setState(() {
        currentIndex++;
        showFront = true;
      });
    }
  }

  void previousCard() {
    if (currentIndex > 0) {
      setState(() {
        currentIndex--;
        showFront = true;
      });
    }
  }

  void shuffleCards() {
    setState(() {
      flashcards.shuffle();
      currentIndex = 0;
      showFront = true;
    });
  }

  void restartCards() {
    setState(() {
      currentIndex = 0;
      showFront = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return Scaffold(
        appBar: AppBar(
          title: const Text("Generating Flashcards"),
        ),
        body: const Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    if (flashcards.isEmpty) {
      return Scaffold(
        appBar: AppBar(
          title: const Text("Flashcards"),
        ),
        body: const Center(
          child: Text(
            "Unable to generate flashcards.",
            style: TextStyle(fontSize: 18),
          ),
        ),
      );
    }

    final card = flashcards[currentIndex];

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text("AI Flashcards"),
        actions: [
          IconButton(
            icon: const Icon(Icons.shuffle),
            onPressed: shuffleCards,
          ),
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: restartCards,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            LinearProgressIndicator(
              value: (currentIndex + 1) / flashcards.length,
            ),
            const SizedBox(height: 12),
            Text(
              "${currentIndex + 1} / ${flashcards.length}",
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 25),
            Expanded(
              child: FlashcardWidget(
                text: showFront ? card.front : card.back,
                isFront: showFront,
                onTap: () {
                  setState(() {
                    showFront = !showFront;
                  });
                },
              ),
            ),
            const SizedBox(height: 25),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: currentIndex == 0 ? null : previousCard,
                    icon: const Icon(Icons.arrow_back),
                    label: const Text("Previous"),
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed:
                        currentIndex == flashcards.length - 1 ? null : nextCard,
                    icon: const Icon(Icons.arrow_forward),
                    label: const Text("Next"),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
