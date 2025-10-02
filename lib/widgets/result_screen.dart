import 'package:adv_basics/widgets/question_summary.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:adv_basics/data/questions.dart';

class ResultsScreen extends StatelessWidget {
  const ResultsScreen({super.key, required this.onRestart, required this.choosenAnswers});

  final List<String> choosenAnswers;
  final void Function() onRestart;
  void restartQuiz() {
  }

  List<Map<String, Object>> getSummeryData() {
    final List<Map<String, Object>> summery = [];

    for (var i = 0; i < choosenAnswers.length; i++) {
      summery.add({
        'question_index': i,
        'question': questions[i].question,
        'answer': questions[i].options[0],
        'choosen_answer': choosenAnswers[i]
      });
    }

    return summery;
  }

  @override
  Widget build(BuildContext context) {
    var summaryData = getSummeryData();
    var totalQuestion = questions.length;
    var correctQuestion = summaryData.where((data) {
      return data['answer'] == data['choosen_answer'];
    }).length;

    return SizedBox(
      width: double.infinity,
      child: Container(
        margin: const EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
                "You answered $correctQuestion out of $totalQuestion questions"
            ),
            const SizedBox(height: 30,),
            QuestionSummary(summaryData),
            const SizedBox(height: 30,),
            TextButton.icon(
              icon: const Icon(
                Icons.restart_alt,
              ),
              onPressed: onRestart,
              label: const Text(
                  "Restart Quiz",
                style: TextStyle(
                  color: Colors.white
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

}