import 'package:flutter/material.dart';

class QuizLogo extends StatelessWidget {
  const QuizLogo({super.key});


  @override
  Widget build(BuildContext context) {

    return Center(
      child: Image.asset(
        'assets/images/logo.png',
        height: 100,
      ),
    );
  }
}