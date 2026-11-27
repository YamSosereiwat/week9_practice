import 'package:flutter/material.dart';
import 'package:w9_practice/model/quiz.dart';
import '../../widgets/app_button.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({
    super.key,
    required this.quiz,
    required this.answers,
    required this.onReStartPressed,
  });

  final Quiz quiz;
  final List<String> answers;
  final VoidCallback onReStartPressed;

  int get score {
    int correctAnswers = 0;
    for (int i = 0; i < quiz.questions.length; i++) {
      if (i < answers.length && answers[i] == quiz.questions[i].goodAnswer) {
        correctAnswers++;
      }
    }
    return correctAnswers;
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            "You got $score on ${quiz.questions.length} questions",
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 25, color: Colors.white),
          ),
          const SizedBox(height: 30),
          ...quiz.questions.asMap().entries.map((entry) {
            final index = entry.key;
            final question = entry.value;
            final answer =
                index < answers.length ? answers[index] : "Not answered";
            final isCorrect = answer == question.goodAnswer;

            return Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFF7F1FA),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    backgroundColor: isCorrect ? Colors.blue : Colors.pink,
                    child: Icon(
                      isCorrect ? Icons.check : Icons.close,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          question.title,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          "Your answer: $answer",
                          style: TextStyle(
                            color: isCorrect ? Colors.blue : Colors.pink,
                          ),
                        ),
                        Text(
                          "Right answer: ${question.goodAnswer}",
                          style: const TextStyle(color: Colors.black54),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }),
          const SizedBox(height: 18),
          Center(
            child: AppButton(
              "Restart Quiz",
              onTap: onReStartPressed,
              icon: Icons.restart_alt,
            ),
          ),
        ],
      ),
    );
  }
}
