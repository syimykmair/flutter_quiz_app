import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:quiz_app/data/database/database_provider.dart';

@RoutePage()
class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              const SizedBox(height: 20),

              const Text(
                'History',
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 35),

              Expanded(
                child: StreamBuilder(
                  stream: database.watchResults(),

                  builder: (context, snapshot) {
                    if (!snapshot.hasData) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    final results = snapshot.data!;

                    if (results.isEmpty) {
                      return const Center(child: Text('No history'));
                    }

                    return ListView.builder(
                      itemCount: results.length,

                      itemBuilder: (context, index) {
                        final item = results[index];

                        return Container(
                          margin: const EdgeInsets.only(bottom: 18),

                          padding: const EdgeInsets.all(16),

                          decoration: BoxDecoration(
                            color: Colors.white,

                            borderRadius: BorderRadius.circular(8),

                            boxShadow: const [
                              BoxShadow(
                                color: Colors.black12,

                                blurRadius: 12,

                                offset: Offset(0, 5),
                              ),
                            ],
                          ),

                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,

                                  children: [
                                    Text(
                                      'Category: ${item.category}',

                                      style: const TextStyle(
                                        fontSize: 18,

                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),

                                    const SizedBox(height: 10),

                                    Text(
                                      'Correct answers: ${item
                                          .correctAnswers}/${item
                                          .totalQuestions}',

                                      style: TextStyle(
                                        color: Colors.grey.shade500,
                                      ),
                                    ),

                                    const SizedBox(height: 8),

                                    Text(
                                      'Difficulty: ${item.difficulty}',

                                      style: TextStyle(
                                        color: Colors.grey.shade500,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              Column(
                                children: [
                                  const Icon(
                                    Icons.more_horiz,
                                    color: Colors.grey,
                                  ),

                                  const SizedBox(height: 35),

                                  Text(
                                    '${item.createdAt.day}.${item.createdAt
                                        .month}.${item.createdAt.year}',

                                    style: TextStyle(
                                      fontSize: 11,

                                      color: Colors.grey.shade400,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
