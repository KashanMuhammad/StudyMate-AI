import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'firestore_service.dart';

class AddSubjectScreen extends StatefulWidget {
  const AddSubjectScreen({super.key});

  @override
  State<AddSubjectScreen> createState() => _AddSubjectScreenState();
}

class _AddSubjectScreenState extends State<AddSubjectScreen> {
  final FirestoreService firestoreService = FirestoreService();
  final subjectController = TextEditingController();
  final instructorController = TextEditingController();

  @override
  void dispose() {
    subjectController.dispose();
    instructorController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text("Add Subject"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: subjectController,
              decoration: const InputDecoration(
                labelText: "Subject Name",
                prefixIcon: Icon(Icons.book),
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: instructorController,
              decoration: const InputDecoration(
                labelText: "Instructor",
                prefixIcon: Icon(Icons.person),
              ),
            ),
            const SizedBox(height: 35),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () async {
                  if (subjectController.text.trim().isEmpty ||
                      instructorController.text.trim().isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Please fill all fields"),
                      ),
                    );
                    return;
                  }

                  await firestoreService.addSubject(
                    subjectName: subjectController.text.trim(),
                    instructor: instructorController.text.trim(),
                  );

                  if (!mounted) return;

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Subject added successfully."),
                    ),
                  );

                  Navigator.pop(context);
                },
                child: const Text("Save Subject"),
              ),
            )
          ],
        ),
      ),
    );
  }
}
