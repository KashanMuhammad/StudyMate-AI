import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';
import 'package:studymate_ai/quiz_screen.dart';
import 'ai_result_screen.dart';
import 'app_colors.dart';
import 'firestore_service.dart';
import 'flashcard_screen.dart';

class ReadNoteScreen extends StatefulWidget {
  final String documentId;
  final String title;
  final String note;
  final String subject;

  const ReadNoteScreen({
    super.key,
    required this.documentId,
    required this.title,
    required this.note,
    required this.subject,
  });

  @override
  State<ReadNoteScreen> createState() => _ReadNoteScreenState();
}

class _ReadNoteScreenState extends State<ReadNoteScreen> {
  final FirestoreService firestoreService = FirestoreService();

  late TextEditingController titleController;
  late TextEditingController noteController;

  bool isEditing = false;
  bool isSaving = false;
  bool _isAILoading = false; // ✅ Added for loading state

  @override
  void initState() {
    super.initState();

    titleController = TextEditingController(text: widget.title);
    noteController = TextEditingController(text: widget.note);
  }

  @override
  void dispose() {
    titleController.dispose();
    noteController.dispose();
    super.dispose();
  }

  // ✅ Helper method to track AI usage and navigate
  Future<void> _navigateWithAI({
    required String title,
    required String note,
    required Future<String> Function(dynamic ai, String note) action,
    required String featureName,
  }) async {
    // Don't proceed if note is empty
    if (noteController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Note is empty. Please add some content first."),
        ),
      );
      return;
    }

    setState(() {
      _isAILoading = true;
    });

    try {
      // ✅ Track AI usage BEFORE navigating
      await firestoreService.increaseAIUsage();
      // Optionally track specific feature
      // await firestoreService.trackAIFeature(featureName);

      print('✅ AI Usage tracked for: $featureName');

      if (!mounted) return;

      // Navigate to AI result screen
      await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => AIResultScreen(
            title: title,
            note: noteController.text,
            action: action,
          ),
        ),
      );

    } catch (e) {
      print('❌ Error tracking AI usage: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: ${e.toString()}'),
            backgroundColor: Colors.orange,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isAILoading = false;
        });
      }
    }
  }

  Future<void> saveChanges() async {
    if (titleController.text.trim().isEmpty ||
        noteController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please fill all fields."),
        ),
      );
      return;
    }

    setState(() {
      isSaving = true;
    });

    await firestoreService.updateNote(
      documentId: widget.documentId,
      title: titleController.text.trim(),
      note: noteController.text.trim(),
    );

    setState(() {
      isSaving = false;
      isEditing = false;
    });

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Note Updated Successfully"),
      ),
    );
  }

  void shareNote() {
    Share.share(
      "${titleController.text}\n\n${noteController.text}",
    );
  }

  int get wordCount {
    return noteController.text
        .trim()
        .split(RegExp(r'\s+'))
        .where((word) => word.isNotEmpty)
        .length;
  }

  int get readingTime {
    final words = wordCount;

    if (words == 0) return 0;

    return (words / 200).ceil();
  }

  Future<void> deleteNote() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Delete Note"),
        content: const Text(
          "Are you sure you want to delete this note?",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text("Delete"),
          ),
        ],
      ),
    );

    if (confirm != true) return;

    await firestoreService.deleteNote(widget.documentId);

    if (!mounted) return;

    Navigator.pop(context);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Note Deleted"),
      ),
    );
  }

  void copyNote() {
    Clipboard.setData(
      ClipboardData(
        text: "${titleController.text}\n\n${noteController.text}",
      ),
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Note Copied"),
      ),
    );
  }

  Widget _aiButton({
    required IconData icon,
    required String title,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: _isAILoading ? null : onTap, // ✅ Disable when loading
      borderRadius: BorderRadius.circular(18),
      child: Container(
        decoration: BoxDecoration(
          color: color.withOpacity(0.08),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: color.withOpacity(0.25),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: color,
              size: 22,
            ),
            const SizedBox(width: 8),
            Text(
              title,
              style: TextStyle(
                color: color,
                fontWeight: FontWeight.bold,
                fontSize: 15,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text("Study Note"),
        // ✅ Show AI usage count in app bar
        actions: [
          // AI Usage Counter
          StreamBuilder<int>(
            stream: firestoreService.getAIUsageCount(),
            builder: (context, snapshot) {
              final count = snapshot.data ?? 0;
              return Container(
                padding: const EdgeInsets.symmetric(horizontal: 8),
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
          IconButton(
            tooltip: "Copy",
            icon: const Icon(Icons.copy),
            onPressed: copyNote,
          ),
          IconButton(
            tooltip: "Share",
            icon: const Icon(Icons.share),
            onPressed: shareNote,
          ),
          PopupMenuButton<String>(
            onSelected: (value) {
              if (value == "edit") {
                setState(() {
                  isEditing = true;
                });
              }

              if (value == "save") {
                saveChanges();
              }

              if (value == "delete") {
                deleteNote();
              }
            },
            itemBuilder: (_) => [
              PopupMenuItem(
                value: isEditing ? "save" : "edit",
                child: Row(
                  children: [
                    Icon(
                      isEditing ? Icons.save : Icons.edit,
                    ),
                    const SizedBox(width: 10),
                    Text(
                      isEditing ? "Save Changes" : "Edit Note",
                    ),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: "delete",
                child: Row(
                  children: [
                    Icon(
                      Icons.delete,
                      color: Colors.red,
                    ),
                    SizedBox(width: 10),
                    Text("Delete"),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Subject Card
                Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(18),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 28,
                          backgroundColor: AppColors.primary.withOpacity(.15),
                          child: const Icon(
                            Icons.menu_book,
                            color: AppColors.primary,
                          ),
                        ),
                        const SizedBox(width: 15),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                "Subject",
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontSize: 13,
                                ),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                widget.subject,
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // Statistics
                Row(
                  children: [
                    Expanded(
                      child: Card(
                        child: Padding(
                          padding: const EdgeInsets.all(15),
                          child: Column(
                            children: [
                              const Icon(
                                Icons.text_fields,
                                color: AppColors.primary,
                              ),
                              const SizedBox(height: 8),
                              Text(
                                "$wordCount",
                                style: const TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const Text("Words"),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Card(
                        child: Padding(
                          padding: const EdgeInsets.all(15),
                          child: Column(
                            children: [
                              const Icon(
                                Icons.schedule,
                                color: Colors.orange,
                              ),
                              const SizedBox(height: 8),
                              Text(
                                "$readingTime min",
                                style: const TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const Text("Reading Time"),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 25),

                // Note Title
                TextField(
                  controller: titleController,
                  readOnly: !isEditing,
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                  ),
                ),

                const Divider(),

                const SizedBox(height: 15),

                // Note Content
                Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(18),
                    child: TextField(
                      controller: noteController,
                      readOnly: !isEditing,
                      maxLines: null,
                      style: const TextStyle(
                        fontSize: 18,
                        height: 1.8,
                      ),
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        hintText: "Write your notes...",
                      ),
                    ),
                  ),
                ),

                if (isSaving)
                  const Padding(
                    padding: EdgeInsets.only(top: 25),
                    child: Center(
                      child: CircularProgressIndicator(),
                    ),
                  ),

                const SizedBox(height: 30),

                const Divider(),

                const SizedBox(height: 15),

                const Text(
                  "AI Study Assistant",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                const Text(
                  "Use AI to understand and revise this note.",
                  style: TextStyle(
                    color: Colors.grey,
                  ),
                ),
                GridView.count(
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 1.8,
                  children: [
                    // 1️⃣ EXPLAIN
                    _aiButton(
                      icon: Icons.psychology,
                      title: "Explain",
                      color: Colors.blue,
                      onTap: () {
                        _navigateWithAI(
                          title: "AI Explanation",
                          note: noteController.text,
                          action: (ai, note) => ai.explainNote(note),
                          featureName: 'explain',
                        );
                      },
                    ),

                    // 2️⃣ SUMMARIZE
                    _aiButton(
                      icon: Icons.summarize,
                      title: "Summarize",
                      color: Colors.green,
                      onTap: () {
                        _navigateWithAI(
                          title: "Summary",
                          note: noteController.text,
                          action: (ai, note) => ai.summarizeNote(note),
                          featureName: 'summarize',
                        );
                      },
                    ),

                    // 3️⃣ QUIZ
                    _aiButton(
                      icon: Icons.quiz,
                      title: "Quiz",
                      color: Colors.orange,
                      onTap: () async {
                        if (noteController.text.trim().isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Note is empty. Please add some content first."),
                            ),
                          );
                          return;
                        }

                        setState(() {
                          _isAILoading = true;
                        });

                        try {
                          // ✅ Track AI usage for Quiz
                          await firestoreService.increaseAIUsage();
                          print('✅ AI Usage tracked for: quiz');

                          if (!mounted) return;

                          await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => QuizScreen(
                                note: noteController.text,
                              ),
                            ),
                          );

                        } catch (e) {
                          print('❌ Error tracking AI usage: $e');
                          if (mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Error: ${e.toString()}'),
                                backgroundColor: Colors.orange,
                              ),
                            );
                          }
                        } finally {
                          if (mounted) {
                            setState(() {
                              _isAILoading = false;
                            });
                          }
                        }
                      },
                    ),

                    // 4️⃣ FLASHCARDS
                    _aiButton(
                      icon: Icons.style,
                      title: "Flashcards",
                      color: Colors.purple,
                      onTap: () async {
                        if (noteController.text.trim().isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Note is empty. Please add some content first."),
                            ),
                          );
                          return;
                        }

                        setState(() {
                          _isAILoading = true;
                        });

                        try {
                          // ✅ Track AI usage for Flashcards
                          await firestoreService.increaseAIUsage();
                          print('✅ AI Usage tracked for: flashcards');

                          if (!mounted) return;

                          await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => FlashcardScreen(
                                note: noteController.text,
                              ),
                            ),
                          );

                        } catch (e) {
                          print('❌ Error tracking AI usage: $e');
                          if (mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Error: ${e.toString()}'),
                                backgroundColor: Colors.orange,
                              ),
                            );
                          }
                        } finally {
                          if (mounted) {
                            setState(() {
                              _isAILoading = false;
                            });
                          }
                        }
                      },
                    ),

                    // 5️⃣ KEY POINTS
                    _aiButton(
                      icon: Icons.star,
                      title: "Key Points",
                      color: Colors.red,
                      onTap: () {
                        _navigateWithAI(
                          title: "Key Points",
                          note: noteController.text,
                          action: (ai, note) => ai.keyPoints(note),
                          featureName: 'key_points',
                        );
                      },
                    ),

                    // 6️⃣ TRANSLATE
                    _aiButton(
                      icon: Icons.translate,
                      title: "Translate",
                      color: Colors.teal,
                      onTap: () {
                        _navigateWithAI(
                          title: "Urdu Translation",
                          note: noteController.text,
                          action: (ai, note) => ai.translateToUrdu(note),
                          featureName: 'translate',
                        );
                      },
                    ),
                  ],
                ),

                const SizedBox(height: 30),
                const SizedBox(height: 20),
              ],
            ),
          ),
          // ✅ Loading overlay
          if (_isAILoading)
            Container(
              color: Colors.black.withOpacity(0.3),
              child: const Center(
                child: Card(
                  child: Padding(
                    padding: EdgeInsets.all(20),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CircularProgressIndicator(),
                        SizedBox(height: 16),
                        Text(
                          'Generating with AI...',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}