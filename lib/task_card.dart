import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../app_colors.dart';

class TaskCard extends StatelessWidget {
  final String title;
  final String description;
  final String subject;
  final String priority;
  final DateTime dueDate;
  final bool isCompleted;

  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final ValueChanged<bool?> onChanged;

  const TaskCard({
    super.key,
    required this.title,
    required this.description,
    required this.subject,
    required this.priority,
    required this.dueDate,
    required this.isCompleted,
    required this.onEdit,
    required this.onDelete,
    required this.onChanged,
  });

  Color getPriorityColor() {
    switch (priority.toLowerCase()) {
      case "high":
        return Colors.red;

      case "medium":
        return Colors.orange;

      default:
        return Colors.green;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,

      margin: const EdgeInsets.only(bottom: 16),

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),

      child: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            Row(
              children: [

                Checkbox(
                  value: isCompleted,
                  activeColor: AppColors.primary,
                  onChanged: onChanged,
                ),

                Expanded(
                  child: Text(
                    title,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      decoration: isCompleted
                          ? TextDecoration.lineThrough
                          : null,
                    ),
                  ),
                ),

                IconButton(
                  icon: const Icon(Icons.edit),
                  onPressed: onEdit,
                ),

                IconButton(
                  icon: const Icon(
                    Icons.delete,
                    color: Colors.red,
                  ),
                  onPressed: onDelete,
                ),
              ],
            ),

            if (description.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(left: 12),

                child: Text(
                  description,
                  style: TextStyle(
                    color: Colors.grey.shade700,
                  ),
                ),
              ),

            const SizedBox(height: 15),

            Wrap(
              spacing: 10,
              runSpacing: 10,

              children: [

                Chip(
                  avatar: const Icon(
                    Icons.menu_book,
                    size: 18,
                  ),
                  label: Text(subject),
                ),

                Chip(
                  backgroundColor:
                  getPriorityColor().withOpacity(.15),

                  avatar: Icon(
                    Icons.flag,
                    color: getPriorityColor(),
                    size: 18,
                  ),

                  label: Text(
                    priority,
                    style: TextStyle(
                      color: getPriorityColor(),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                Chip(
                  avatar: const Icon(
                    Icons.calendar_today,
                    size: 18,
                  ),
                  label: Text(
                    DateFormat(
                      "dd MMM yyyy",
                    ).format(dueDate),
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