import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import 'tables/quiz_results_table.dart';

part 'app_database.g.dart';


@DriftDatabase(
  tables: [
    QuizResults,
  ],
)
class AppDatabase extends _$AppDatabase {

  AppDatabase()
      : super(
    driftDatabase(
      name: 'quiz_database',
    ),
  );


  @override
  int get schemaVersion => 1;


  Future<void> saveQuizResult({
    required String category,
    required String difficulty,
    required int totalQuestions,
    required int correctAnswers,
  }) async {

    await into(quizResults).insert(
      QuizResultsCompanion.insert(
        category: category,
        difficulty: difficulty,
        totalQuestions: totalQuestions,
        correctAnswers: correctAnswers,
        createdAt: DateTime.now(),
      ),
    );

  }

  Future<void> clearHistory() async {

    await delete(quizResults).go();

  }


  Stream<List<QuizResult>> watchResults() {
    return select(quizResults).watch();
  }

}
