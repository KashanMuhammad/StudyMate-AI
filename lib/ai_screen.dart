import 'package:flutter/material.dart';

import 'ai_service.dart';
import 'app_colors.dart';

class AIScreen extends StatefulWidget {
  const AIScreen({super.key});

  @override
  State<AIScreen> createState() => _AIScreenState();
}

class _AIScreenState extends State<AIScreen> {
  final TextEditingController controller = TextEditingController();

  final AIService ai = AIService();

  String output = "";

  bool loading = false;

  Future<void> generate(String prompt) async {
    setState(() {
      loading = true;
      output = "";
    });

    final response = await ai.askAI(prompt);

    setState(() {
      output = response;
      loading = false;
    });
  }

  Widget aiButton(String title, String instruction) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: SizedBox(
        width: double.infinity,
        height: 50,
        child: ElevatedButton(
          onPressed: () {

            if (controller.text.trim().isEmpty) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("Please enter some text"),
                ),
              );
              return;
            }

            generate("$instruction\n\n${controller.text}");
          },
          child: Text(title),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        title: const Text("StudyMate AI"),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            TextField(
              controller: controller,
              maxLines: 7,
              decoration: InputDecoration(
                hintText: "Paste notes or enter a topic...",
                filled: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 20),

            aiButton(
              "📝 Summarize",
              "Summarize these notes in easy bullet points.",
            ),

            aiButton(
              "💡 Explain",
              "Explain this topic in simple language for a university student.",
            ),

            aiButton(
              "❓ Generate Quiz",
              "Generate 10 multiple-choice questions with answers.",
            ),

            aiButton(
              "🧠 Flashcards",
              "Generate flashcards in Question : Answer format.",
            ),

            const SizedBox(height: 20),

            if (loading)
              const CircularProgressIndicator()
            else
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: const [
                    BoxShadow(
                      blurRadius: 6,
                      color: Colors.black12,
                    )
                  ],
                ),
                child: SelectableText(
                  output.isEmpty
                      ? "AI response will appear here."
                      : output,
                  style: const TextStyle(
                    fontSize: 16,
                    height: 1.5,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}