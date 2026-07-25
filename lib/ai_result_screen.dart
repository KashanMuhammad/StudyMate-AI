import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';

import 'app_colors.dart';
import 'ai_service.dart';

class AIResultScreen extends StatefulWidget {
  final String title;
  final String note;
  final Future<String> Function(AIService service, String note) action;

  const AIResultScreen({
    super.key,
    required this.title,
    required this.note,
    required this.action,
  });

  @override
  State<AIResultScreen> createState() => _AIResultScreenState();
}

class _AIResultScreenState extends State<AIResultScreen> {
  final AIService aiService = AIService();

  bool isLoading = true;
  String result = "";

  @override
  void initState() {
    super.initState();
    loadAI();
  }

  Future<void> loadAI() async {
    try {
      final response =
      await widget.action(aiService, widget.note);

      if (!mounted) return;

      setState(() {
        result = response;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        result = e.toString();
        isLoading = false;
      });
    }
  }

  void copyResult() {
    Clipboard.setData(
      ClipboardData(text: result),
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Copied Successfully"),
      ),
    );
  }

  void shareResult() {
    Share.share(result);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        title: Text(widget.title),

        actions: [

          IconButton(
            icon: const Icon(Icons.copy),
            onPressed: isLoading ? null : copyResult,
          ),

          IconButton(
            icon: const Icon(Icons.share),
            onPressed: isLoading ? null : shareResult,
          ),
        ],
      ),

      body: isLoading
          ? const Center(
        child: CircularProgressIndicator(),
      )
          : SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Card(
          elevation: 3,

          shape: RoundedRectangleBorder(
            borderRadius:
            BorderRadius.circular(18),
          ),

          child: Padding(
            padding: const EdgeInsets.all(20),

            child: SelectableText(
              result,

              style: const TextStyle(
                fontSize: 18,
                height: 1.7,
              ),
            ),
          ),
        ),
      ),
    );
  }
}