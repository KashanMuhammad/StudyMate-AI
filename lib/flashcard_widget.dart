import 'package:flutter/material.dart';

class FlashcardWidget extends StatelessWidget {
  final String text;
  final bool isFront;
  final VoidCallback onTap;

  const FlashcardWidget({
    super.key,
    required this.text,
    required this.isFront,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,

      child: AnimatedContainer(
        duration: const Duration(milliseconds: 400),

        width: double.infinity,
        height: 420,

        padding: const EdgeInsets.all(25),

        decoration: BoxDecoration(
          color: Colors.white,

          borderRadius: BorderRadius.circular(25),

          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(.08),
              blurRadius: 15,
              offset: const Offset(0, 8),
            ),
          ],
        ),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Icon(
              isFront
                  ? Icons.help_outline
                  : Icons.lightbulb,

              size: 45,

              color: Theme.of(context).primaryColor,
            ),

            const SizedBox(height: 25),

            Text(
              isFront ? "Question" : "Answer",

              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 25),

            Expanded(
              child: Center(
                child: SingleChildScrollView(
                  child: Text(
                    text,

                    textAlign: TextAlign.center,

                    style: const TextStyle(
                      fontSize: 22,
                      height: 1.6,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 15),

            const Text(
              "Tap to Flip",
              style: TextStyle(
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}