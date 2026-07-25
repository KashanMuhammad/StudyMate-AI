import 'package:flutter/material.dart';

import 'ai_service.dart';
import 'app_colors.dart';
import 'quiz_question.dart';
import 'quiz_option_tile.dart';

class QuizScreen extends StatefulWidget {
  final String note;

  const QuizScreen({
    super.key,
    required this.note,
  });

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  final AIService aiService = AIService();

  List<QuizQuestion> questions = [];

  bool isLoading = true;

  int currentQuestion = 0;

  int score = 0;

  int? selectedAnswer;

  @override
  void initState() {
    super.initState();
    loadQuiz();
  }

  Future<void> loadQuiz() async {
    try {
      final json =
      await aiService.generateQuizJson(widget.note);

      questions = json
          .map<QuizQuestion>(
            (e) => QuizQuestion.fromJson(e),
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

  void nextQuestion() {
    if (selectedAnswer == null) return;

    if (selectedAnswer ==
        questions[currentQuestion].correctAnswer) {
      score++;
    }

    if (currentQuestion < questions.length - 1) {
      setState(() {
        currentQuestion++;
        selectedAnswer = null;
      });
    } else {
      showScore();
    }
  }

  void showScore() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) {
        return AlertDialog(
          title: const Text(
            "Quiz Completed 🎉",
          ),
          content: Text(
            "Your Score\n\n$score / ${questions.length}",
            textAlign: TextAlign.center,
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pop(context);
              },
              child: const Text("Back"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return Scaffold(
        appBar: AppBar(
          title: const Text("Generating Quiz"),
        ),
        body: const Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    if (questions.isEmpty) {
      return Scaffold(
        appBar: AppBar(),
        body: const Center(
          child: Text(
            "Unable to generate quiz.",
          ),
        ),
      );
    }

    final q = questions[currentQuestion];

    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        title: const Text("AI Quiz"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            LinearProgressIndicator(
              value: (currentQuestion + 1) / questions.length,
            ),

            const SizedBox(height: 20),

            Text(
              "Question ${currentQuestion + 1} of ${questions.length}",
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 25),

            Text(
              q.question,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            Expanded(
              child: ListView.builder(
                itemCount: q.options.length,
                itemBuilder: (_, index) {
                  return QuizOptionTile(
                    option: q.options[index],
                    selected: selectedAnswer == index,
                    onTap: () {
                      setState(() {
                        selectedAnswer = index;
                      });
                    },
                  );
                },
              ),
            ),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed:
                selectedAnswer == null ? null : nextQuestion,
                child: Text(
                  currentQuestion == questions.length - 1
                      ? "Finish"
                      : "Next",
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}