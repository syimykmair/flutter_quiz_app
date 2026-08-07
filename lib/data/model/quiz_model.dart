class QuizModel {
  final String category;
  final String question;
  final String correct_answer;
  final List<String> incorrect_answers;
  final String difficulty;

  QuizModel(
      this.category,
      this.question,
      this.correct_answer,
      this.incorrect_answers,
      this.difficulty,
      );

  factory QuizModel.fromJson(Map<String, dynamic> json) {
    return QuizModel(
      json['category'],
      json['question'],
      json['correct_answer'],
      List<String>.from(json['incorrect_answers']),
      json['difficulty'],
    );
  }
}