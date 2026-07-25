import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:studymate_ai/suggestion_chip.dart';
import 'package:studymate_ai/typing_indicator.dart';
import 'package:studymate_ai/firestore_service.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../app_colors.dart';
import 'ai_service.dart';
import 'chat_bubble.dart';
import 'chat_message.dart';

class AIChatScreen extends StatefulWidget {
  const AIChatScreen({super.key});

  @override
  State<AIChatScreen> createState() => _AIChatScreenState();
}

class _AIChatScreenState extends State<AIChatScreen> {
  final AIService aiService = AIService();
  final FirestoreService _firestoreService = FirestoreService();

  final TextEditingController controller = TextEditingController();
  final ScrollController scrollController = ScrollController();
  final List<ChatMessage> messages = [];

  bool isTyping = false;

  @override
  void initState() {
    super.initState();

    // Check if user document exists
    _checkUserDocument();

    messages.add(
      ChatMessage(
        message:
        "👋 Hello! I'm StudyMate AI.\n\nAsk me anything about your studies.",
        isUser: false,
        time: DateTime.now(),
      ),
    );
  }

  // ✅ Check if user document exists
  Future<void> _checkUserDocument() async {
    try {
      final uid = FirebaseAuth.instance.currentUser!.uid;
      final doc = await FirebaseFirestore.instance
          .collection('users')
          .doc(uid)
          .get();

      if (!doc.exists) {
        print('⚠️ User document not found! Creating...');
        await FirebaseFirestore.instance
            .collection('users')
            .doc(uid)
            .set({
          'name': 'User',
          'email': FirebaseAuth.instance.currentUser!.email ?? '',
          'aiUses': 0,
          'streak': 0,
          'createdAt': FieldValue.serverTimestamp(),
        });
        print('✅ User document created');
      } else {
        print('✅ User document exists');
        print('📊 Current aiUses: ${doc.data()?['aiUses']}');
      }
    } catch (e) {
      print('❌ Error checking user document: $e');
    }
  }

  @override
  void dispose() {
    controller.dispose();
    scrollController.dispose();
    super.dispose();
  }

  Future<void> sendMessage(String text) async {
    if (text.trim().isEmpty) return;

    controller.clear();

    setState(() {
      messages.add(
        ChatMessage(
          message: text,
          isUser: true,
          time: DateTime.now(),
        ),
      );
      isTyping = true;
    });

    scrollToBottom();

    final reply = await aiService.askAI(text);

    if (!mounted) return;

    // ✅ Increment AI usage
    try {
      print('🔄 Incrementing AI usage...');
      await _firestoreService.increaseAIUsage();
      print('✅ AI usage incremented successfully');

      // ✅ Verify the update
      final uid = FirebaseAuth.instance.currentUser!.uid;
      final doc = await FirebaseFirestore.instance
          .collection('users')
          .doc(uid)
          .get();
      print('📊 New AI Uses count: ${doc.data()?['aiUses']}');

    } catch (e) {
      print('❌ Error: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error tracking AI usage: $e'),
            backgroundColor: Colors.orange,
          ),
        );
      }
    }

    setState(() {
      isTyping = false;
      messages.add(
        ChatMessage(
          message: reply,
          isUser: false,
          time: DateTime.now(),
        ),
      );
    });

    scrollToBottom();
  }

  void scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 300), () {
      if (scrollController.hasClients) {
        scrollController.animateTo(
          scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeOut,
        );
      }
    });
  }

  Widget buildSuggestion(String text) {
    return SuggestionChip(
      text: text,
      onTap: () {
        sendMessage(text);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text("StudyMate AI"),
        centerTitle: true,
        // ✅ Show current AI usage count
        actions: [
          StreamBuilder<int>(
            stream: _firestoreService.getAIUsageCount(),
            builder: (context, snapshot) {
              final count = snapshot.data ?? 0;
              print('📊 StreamBuilder received: $count');
              return Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Row(
                  children: [
                    const Icon(Icons.smart_toy, size: 18),
                    const SizedBox(width: 4),
                    Text(
                      '$count',
                      style: const TextStyle(fontSize: 14),
                    ),
                  ],
                ),
              );
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        children: [
          const SizedBox(height: 10),
          SizedBox(
            height: 45,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              children: [
                buildSuggestion("Explain Artificial Intelligence"),
                const SizedBox(width: 10),
                buildSuggestion("Summarize Machine Learning"),
                const SizedBox(width: 10),
                buildSuggestion("Give me interview questions"),
                const SizedBox(width: 10),
                buildSuggestion("Explain in simple words"),
                const SizedBox(width: 10),
                buildSuggestion("Translate into Urdu"),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: ListView.builder(
              controller: scrollController,
              padding: const EdgeInsets.only(bottom: 10),
              itemCount: messages.length,
              itemBuilder: (_, index) {
                final msg = messages[index];
                return ChatBubble(
                  message: msg.message,
                  isUser: msg.isUser,
                );
              },
            ),
          ),
          if (isTyping) const TypingIndicator(),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: const BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  blurRadius: 8,
                  color: Colors.black12,
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: controller,
                    minLines: 1,
                    maxLines: 5,
                    decoration: InputDecoration(
                      hintText: "Ask StudyMate AI...",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    onSubmitted: sendMessage,
                  ),
                ),
                const SizedBox(width: 10),
                CircleAvatar(
                  radius: 26,
                  backgroundColor: AppColors.primary,
                  child: IconButton(
                    icon: const Icon(
                      Icons.send,
                      color: Colors.white,
                    ),
                    onPressed: () {
                      sendMessage(controller.text);
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}