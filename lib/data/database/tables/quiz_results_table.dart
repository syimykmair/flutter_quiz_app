import 'package:drift/drift.dart';


class QuizResults extends Table {

  IntColumn get id => integer().autoIncrement()();


  TextColumn get category => text()();


  TextColumn get difficulty => text()();


  IntColumn get totalQuestions => integer()();


  IntColumn get correctAnswers => integer()();


  DateTimeColumn get createdAt => dateTime()();

}