import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:studymate_ai/task_card.dart';
import 'add_task_screen.dart';
import 'app_colors.dart';
import 'firestore_service.dart';

class PlannerScreen extends StatelessWidget {
  PlannerScreen({super.key});

  final FirestoreService firestoreService = FirestoreService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        title: const Text("Study Planner"),
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primary,
        child: const Icon(Icons.add, color: Colors.white),
        onPressed: () async {
          try {
            await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const AddTaskScreen(),
              ),
            );
          } catch (e, stackTrace) {
            debugPrint("Navigation Error: $e");
            debugPrintStack(stackTrace: stackTrace);
          }
        },
      ),

       body:
      StreamBuilder<QuerySnapshot>(
        stream: firestoreService.getTasks(),
        builder: (context, snapshot) {

          if (snapshot.connectionState ==
              ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Text(snapshot.error.toString()),
            );
          }

          if (!snapshot.hasData ||
              snapshot.data!.docs.isEmpty) {
            return const Center(
              child: Text(
                "No Tasks Yet\nTap + to create one.",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18),
              ),
            );
          }

          final tasks = snapshot.data!.docs;

          int completed = tasks.where((task) {
            return task["isCompleted"] == true;
          }).length;

          return Column(
            children: [

              Container(
                margin: const EdgeInsets.all(16),
                padding: const EdgeInsets.all(20),

                decoration: BoxDecoration(
                  gradient: AppColors.primaryGradient,
                  borderRadius:
                  BorderRadius.circular(20),
                ),

                child: Row(
                  mainAxisAlignment:
                  MainAxisAlignment.spaceAround,

                  children: [

                    Column(
                      children: [

                        const Text(
                          "Total",
                          style: TextStyle(
                            color: Colors.white70,
                          ),
                        ),

                        Text(
                          "${tasks.length}",
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                      ],
                    ),

                    Column(
                      children: [

                        const Text(
                          "Completed",
                          style: TextStyle(
                            color: Colors.white70,
                          ),
                        ),

                        Text(
                          "$completed",
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                      ],
                    ),

                    Column(
                      children: [

                        const Text(
                          "Remaining",
                          style: TextStyle(
                            color: Colors.white70,
                          ),
                        ),

                        Text(
                          "${tasks.length - completed}",
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                      ],
                    ),

                  ],
                ),
              ),

              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                  ),

                  itemCount: tasks.length,

                  itemBuilder: (context, index) {

                    final task = tasks[index];

                    return TaskCard(

                      title: task["title"],

                      description:
                      task["description"],

                      subject: task["subject"],

                      priority: task["priority"],

                      dueDate:
                      DateTime.parse(task["dueDate"]),

                      isCompleted:
                      task["isCompleted"],

                      onChanged: (value) {

                        firestoreService.toggleTask(
                          task.id,
                          value ?? false,
                        );

                      },

                      onDelete: () {

                        firestoreService.deleteTask(
                          task.id,
                        );

                      },

                      onEdit: () {

                        ScaffoldMessenger.of(context)
                            .showSnackBar(
                          const SnackBar(
                            content: Text(
                              "Edit Task Coming Next",
                            ),
                          ),
                        );

                      },

                    );

                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}