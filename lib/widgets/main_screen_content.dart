import 'package:flutter/material.dart';

class MainScreen extends StatelessWidget {
  const MainScreen(this.startQuiz, {super.key});

  final void Function() startQuiz;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(
          "assets/quiz-logo.png",
          width: 300,
          color: const Color.fromARGB(150, 255, 255, 255),
        ),
        // Opacity(
        //     opacity: 0.5,
        //     child: Image.asset(
        //       "assets/quiz-logo.png",
        //       width: 300,
        //     )
        // ),
        const SizedBox(height: 30,),
        const Text("Learn Flutter the fun way",style: TextStyle(
          fontSize: 24,
          color: Colors.white
        ),),
        const SizedBox(height: 30,),
        OutlinedButton.icon(
          onPressed: startQuiz,
          style: OutlinedButton.styleFrom(
            foregroundColor: Colors.white,

          ),
          icon: const Icon(
            Icons.arrow_right_alt
          ),
          label: const Text("Start Quiz"),
        )
      ],
    );
  }

}