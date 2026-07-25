import 'package:flutter/material.dart';

class TypingIndicator extends StatelessWidget {
  const TypingIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(15),
      child: Row(
        children: [

          CircleAvatar(
            radius: 18,
            child: Icon(Icons.smart_toy),
          ),

          SizedBox(width: 12),

          Text(
            "StudyMate AI is typing...",
            style: TextStyle(
              fontStyle: FontStyle.italic,
            ),
          ),
        ],
      ),
    );
  }
}