import 'package:flutter/material.dart';
import 'ai_chat_screen.dart';
import 'app_colors.dart';
import 'firestore_service.dart';
import 'notes_screen.dart';
import 'subjects_screen.dart';
import 'planner_screen.dart';
import 'profile_screen.dart';

class DashboardScreen extends StatelessWidget {
   DashboardScreen({super.key});
  final FirestoreService firestoreService = FirestoreService();
  Widget buildCard({
    required IconData icon,
    required String title,
    required String value,
    required Gradient gradient,
  }) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Icon(icon, color: Colors.white, size: 35),
          const SizedBox(height: 10),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            title,
            style: const TextStyle(
              color: Colors.white70,
            ),
          ),
        ],
      ),
    );
  }

  Widget quickButton(
    BuildContext context,
    IconData icon,
    String title,
    Widget page,
  ) {
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => page),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: const [
            BoxShadow(
              blurRadius: 10,
              color: Colors.black12,
            ),
          ],
        ),
        child: Column(
          children: [
            CircleAvatar(
              radius: 26,
              backgroundColor: AppColors.primary.withOpacity(.1),
              child: Icon(
                icon,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              title,
              textAlign: TextAlign.center,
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
        title: const Text("StudyMate AI"),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_none),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.circular(22),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Hello 👋",
                    style: TextStyle(
                      color: Colors.white70,
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    "Welcome to StudyMate AI",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    "Learn Smarter, Not Harder",
                    style: TextStyle(
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 25),
            const Text(
              "Overview",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 15),
            GridView.count(
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              crossAxisCount: 2,
              crossAxisSpacing: 15,
              mainAxisSpacing: 15,
              childAspectRatio: 1.2,
              children: [
                StreamBuilder<int>(
                  stream: firestoreService.getSubjectCount(),
                  builder: (context, snapshot) {
                    return buildCard(
                      icon: Icons.book,
                      title: "Subjects",
                      value: "${snapshot.data ?? 0}",
                      gradient: AppColors.purpleGradient,
                    );
                  },
                ),
                StreamBuilder<int>(
                  stream: firestoreService.getNoteCount(),
                  builder: (context, snapshot) {
                    return buildCard(
                      icon: Icons.note,
                      title: "Notes",
                      value: "${snapshot.data ?? 0}",
                      gradient: AppColors.greenGradient,
                    );
                  },
                ),
                StreamBuilder<int>(
                  stream: firestoreService.getAIUsageCount(),
                  builder: (context, snapshot) {
                    return buildCard(
                      icon: Icons.smart_toy,
                      title: "AI Uses",
                      value: "${snapshot.data ?? 0}",
                      gradient: AppColors.orangeGradient,
                    );
                  },
                ),
                StreamBuilder<int>(
                  stream: firestoreService.getStreak(),
                  builder: (context, snapshot) {
                    return buildCard(
                      icon: Icons.local_fire_department,
                      title: "Streak",
                      value: "${snapshot.data ?? 0} Days",
                      gradient: AppColors.blueGradient,
                    );
                  },
                ),
              ],
            ),
            const SizedBox(height: 25),
            const Text(
              "Quick Actions",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 15),
            GridView.count(
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              crossAxisCount: 2,
              crossAxisSpacing: 15,
              mainAxisSpacing: 15,
              childAspectRatio: 1.15,
              children: [
                quickButton(
                  context,
                  Icons.menu_book,
                  "Subjects",
                  SubjectsScreen(),
                ),
                quickButton(
                  context,
                  Icons.note_add,
                  "Add Note",
                  NotesScreen(),
                ),
                quickButton(
                  context,
                  Icons.auto_awesome,
                  "AI Assistant",
                  const AIChatScreen(),
                ),
                quickButton(
                  context,
                  Icons.calendar_month,
                  "Planner",
                  PlannerScreen(),
                ),
              ],
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profile",
          ),
        ],
        onTap: (index) {
          if (index == 1) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => ProfileScreen(),
              ),
            );
          }
        },
      ),
    );
  }
}
