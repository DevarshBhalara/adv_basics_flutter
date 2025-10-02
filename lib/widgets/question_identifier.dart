import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class QuestionIdentifier extends StatelessWidget {

  const QuestionIdentifier(this.questionIndex, this.isCorrectAnswer, {super.key});

  final int questionIndex;
  final bool isCorrectAnswer;

  @override
  Widget build(BuildContext context ) {
    // TODO: implement build
    return Container(
      width: 30,
      height: 30,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: isCorrectAnswer ?
            Colors.lightBlueAccent :
            Colors.pinkAccent,
        borderRadius: BorderRadius.circular(100)
      ),
      child: Text(
        questionIndex.toString(),
        style: const TextStyle(
          color: Colors.black,
          fontWeight: FontWeight.bold,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }

}