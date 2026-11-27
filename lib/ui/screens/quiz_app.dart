import 'package:flutter/material.dart';

import '../../service/quiz_service.dart';
import '../theme/theme.dart';
import 'welcome/welcome_screen.dart';
import 'questions/question_screen.dart';
import 'result/result_screen.dart';

enum ScreenState { welcomeScreen, questionScreen, restartScreen }

class QuizApp extends StatefulWidget {
  final QuizService quizService;

  const QuizApp({super.key, required this.quizService});

  @override
  State<QuizApp> createState() => _QuizAppState();
}

class _QuizAppState extends State<QuizApp> {
  ScreenState currentState = ScreenState.welcomeScreen;
  int currentQuestionIndex = 0;
  List<String> selectedAnswers = [];

  void onStartPressed() {
    setState(() {
      currentQuestionIndex = 0;
      selectedAnswers = [];
      currentState = ScreenState.questionScreen;
    });
  }

  void onAnswerSelected(String answer) {
    setState(() {
      selectedAnswers.add(answer);

      if (currentQuestionIndex < widget.quizService.quiz.questions.length - 1) {
        currentQuestionIndex++;
      } else {
        currentState = ScreenState.restartScreen;
      }
    });
  }

  void onReStartPressed() {
    setState(() {
      currentState = ScreenState.welcomeScreen;
    });
  }

  @override
  Widget build(BuildContext context) {
    final quiz = widget.quizService.quiz;

    Widget screen = switch (currentState) {
      ScreenState.welcomeScreen => WelcomeScreen(
          title: quiz.title,
          onStartPresssed: onStartPressed,
        ),
      ScreenState.questionScreen => QuestionScreen(
          question: quiz.questions[currentQuestionIndex],
          onAnswerSelected: onAnswerSelected,
        ),
      ScreenState.restartScreen => ResultScreen(
          quiz: quiz,
          answers: selectedAnswers,
          onReStartPressed: onReStartPressed,
        ),
    };

    return MaterialApp(
      home: Scaffold(
        backgroundColor: AppTheme.primaryColor,
        body: Center(child: screen),
      ),
    );
  }
}