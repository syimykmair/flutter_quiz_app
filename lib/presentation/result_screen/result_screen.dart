import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:quiz_app/data/database/database_provider.dart';

@RoutePage()
class ResultScreen extends StatefulWidget {
  final int correctAnswers;
  final int totalQuestions;
  final String category;
  final String difficulty;

  const ResultScreen({
    super.key,
    required this.correctAnswers,
    required this.totalQuestions,
    required this.category,
    required this.difficulty,
  });

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  @override
  void initState() {
    super.initState();

    saveResult();
  }

  Future<void> saveResult() async {
    await database.saveQuizResult(
      category: widget.category,
      difficulty: widget.difficulty,
      totalQuestions: widget.totalQuestions,
      correctAnswers: widget.correctAnswers,
    );
  }

  @override
  Widget build(BuildContext context) {
    final double percent =
        (widget.correctAnswers / widget.totalQuestions) * 100;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              const SizedBox(height: 20),

              const Text(
                'Result',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
              ),

              const SizedBox(height: 50),

              // Галочка
              const Icon(Icons.check, size: 100, color: Color(0xFF4FE0B0)),

              const SizedBox(height: 80),

              // Карточка результата
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(25),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 15,
                      offset: Offset(0, 5),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Text(
                      'Category: ${widget.category}',
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 35),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          children: [
                            const Text(
                              'Difficulty:',
                              style: TextStyle(color: Colors.grey),
                            ),

                            Text(
                              widget.difficulty,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),

                        Column(
                          children: [
                            const Text(
                              'Correct answers:',
                              style: TextStyle(color: Colors.grey),
                            ),

                            Text(
                              '${widget.correctAnswers}/${widget.totalQuestions}',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),

                        Column(
                          children: [
                            const Text(
                              'Result:',
                              style: TextStyle(color: Colors.grey),
                            ),

                            Text(
                              '${percent.round()}%',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const Spacer(),

              SizedBox(
                width: 100,
                height: 45,
                child: ElevatedButton(
                  onPressed: () {

                      context.router.popUntilRoot();

                  },

                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF4FE0B0),

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),

                  child: const Text(
                    'Finish',
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ),
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
