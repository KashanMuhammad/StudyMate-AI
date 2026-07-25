import 'package:flutter/material.dart';

class ChatBubble extends StatelessWidget {
  final String message;
  final bool isUser;

  const ChatBubble({
    super.key,
    required this.message,
    required this.isUser,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment:
      isUser ? Alignment.centerRight : Alignment.centerLeft,

      child: Container(
        margin: const EdgeInsets.symmetric(
          vertical: 6,
          horizontal: 10,
        ),

        padding: const EdgeInsets.all(16),

        constraints: const BoxConstraints(
          maxWidth: 320,
        ),

        decoration: BoxDecoration(
          color: isUser
              ? Theme.of(context).primaryColor
              : Colors.grey.shade200,

          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(18),
            topRight: const Radius.circular(18),
            bottomLeft:
            Radius.circular(isUser ? 18 : 0),
            bottomRight:
            Radius.circular(isUser ? 0 : 18),
          ),
        ),

        child: Text(
          message,
          style: TextStyle(
            color:
            isUser ? Colors.white : Colors.black87,
            fontSize: 16,
            height: 1.5,
          ),
        ),
      ),
    );
  }
}