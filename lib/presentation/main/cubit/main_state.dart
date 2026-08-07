part of 'main_cubit.dart';

@immutable
sealed class MainState {}

final class MainInitial extends MainState {}

final class QuizSuccess extends MainState {
  final List<QuizModel> quizList;

  QuizSuccess(this.quizList);
}

final class CategorySuccess extends MainState {
  final List<CategoryModel> categoryList;

  CategorySuccess(this.categoryList);
}

final class Loading extends MainState {}
final class MainError extends MainState {}

