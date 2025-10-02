import 'package:adv_basics/widgets/main_screen_content.dart';
import 'package:adv_basics/widgets/question_screen.dart';
import 'package:adv_basics/widgets/result_screen.dart';
import 'package:flutter/material.dart';
import 'package:adv_basics/data/questions.dart';

class Quiz extends StatefulWidget {
  const Quiz({super.key});

  @override
  State<StatefulWidget> createState() {
    return _QuizState();
  }
}

class _QuizState extends State<Quiz> {
  List<String> selectedAnswers = [];
  var choosenAnswers = [];
  var activeScreen = 'start-screen';

  void switchScreen() {
    setState(() {
      activeScreen = 'question-screen';
    });
  }

  void chooseAnswers(String answers) {
    selectedAnswers.add(answers);

    if (selectedAnswers.length == questions.length) {
      setState(() {
        activeScreen = 'result-screen';
      });
    }
  }

  void onRestart() {
    setState(() {
      selectedAnswers = [];
      activeScreen = 'question-screen';
    });
  }

  @override
  Widget build(BuildContext context) {
    Widget screenWidget = MainScreen(switchScreen);

    if (activeScreen == 'question-screen') {
      screenWidget =  QuestionScreen(onSelectAnswer: chooseAnswers);
    }
    if (activeScreen == 'result-screen') {
      screenWidget = ResultsScreen(choosenAnswers: selectedAnswers, onRestart: onRestart);
    }

    return MaterialApp(
      home: Scaffold(
        body: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.deepPurple, Colors.purpleAccent],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Center(
              child: screenWidget
            )
        ),
      ),
    );
  }

}

