import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:quiz_app/data/model/quiz_model.dart';

import '../../../../router/app_router.gr.dart';

@RoutePage()
class AnswerListScreen extends StatefulWidget {
  final List<QuizModel> listQuiz;

  const AnswerListScreen({super.key, required this.listQuiz});

  @override
  State<AnswerListScreen> createState() => _AnswerListScreenState();
}

class _AnswerListScreenState extends State<AnswerListScreen> {
  int? selectedIndex;
  Color? selectedColor;
  bool isAnswered = false;
  late List<String> listButton;
  int currentQuestionIndex = 0;
  int correctAnswers = 0;

  void loadQuestion() {
    listButton = List.of(
      widget.listQuiz[currentQuestionIndex].incorrect_answers,
    );
    listButton.add(widget.listQuiz[currentQuestionIndex].correct_answer);
    listButton.shuffle();
  }

  void skipQuestion() {
    if (currentQuestionIndex < widget.listQuiz.length - 1) {
      setState(() {
        currentQuestionIndex++;

        selectedIndex = null;
        selectedColor = null;
        isAnswered = false;

        loadQuestion();
      });
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Викторина закончилась')));
    }
  }

  @override
  void initState() {
    super.initState();
    loadQuestion();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            widget.listQuiz[currentQuestionIndex].category,
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: Column(
              spacing: 20,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    children: [
                      SizedBox(height: 20),
                      LinearProgressIndicator(
                        value:
                            (currentQuestionIndex + 1) / widget.listQuiz.length,
                        minHeight: 6,
                        borderRadius: BorderRadius.circular(10),
                        backgroundColor: Colors.grey.shade300,
                        color: const Color(0xFFBE52F2),
                      ),

                      Text(
                        '${currentQuestionIndex + 1}/${widget.listQuiz.length}',
                        style: const TextStyle(fontSize: 12),
                      ),

                      const SizedBox(height: 30),

                      Text(
                        widget.listQuiz[currentQuestionIndex].question,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 20),
                Expanded(
                  child: ListView.separated(
                    itemCount: listButton.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 2),
                    itemBuilder: (context, index) {
                      final item = listButton[index];
                      return ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          minimumSize: const Size(double.infinity, 40),
                          backgroundColor: selectedIndex == index
                              ? selectedColor
                              : Colors.white,

                          foregroundColor: selectedIndex == index
                              ? Colors.white
                              : Colors.blue,

                          side: const BorderSide(color: Colors.blue, width: 1),

                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),

                          elevation: 0,
                        ),
                        onPressed: () async {
                          if (isAnswered) return;
                          setState(() {
                            isAnswered = true;
                            selectedIndex = index;
                            selectedColor = Colors.grey;
                          });

                          await Future.delayed(const Duration(seconds: 1));

                          if (item ==
                              widget.listQuiz[currentQuestionIndex].correct_answer) {
                            setState(() {
                              selectedColor = Colors.green;
                              correctAnswers++;
                            });
                          } else {
                            setState(() {
                              selectedColor = Colors.red;
                            });
                          }

                          await Future.delayed(const Duration(seconds: 1));
                          if (currentQuestionIndex <
                              widget.listQuiz.length - 1) {
                            setState(() {
                              currentQuestionIndex++;

                              selectedIndex = null;
                              selectedColor = null;
                              isAnswered = false;

                              loadQuestion();
                            });
                          } else {

                          context.router.replace(
                          ResultRoute(
                          correctAnswers: correctAnswers,
                          totalQuestions: widget.listQuiz.length,
                          category: widget.listQuiz.first.category,
                          difficulty: widget.listQuiz.first.difficulty,
                          ),
                          );

                          }
                        },
                        child: Text(item, style: const TextStyle(fontSize: 14)),
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(40),
                  child: SizedBox(
                    width: 100,
                    height: 40,
                    child: ElevatedButton(
                      onPressed: skipQuestion,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFFFF6581),
                      ),
                      child: const Text(
                        'Skip',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
