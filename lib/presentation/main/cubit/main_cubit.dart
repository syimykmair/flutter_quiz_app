import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:quiz_app/data/model/category_model.dart';
import 'package:quiz_app/data/model/quiz_model.dart';
import 'package:quiz_app/data/repository/repository.dart';

part 'main_state.dart';

class MainCubit extends Cubit<MainState> {
  MainCubit() : super(MainInitial());

  Future<void> getQuiz({
    int amount = 3,
    int category = 12,
    String? difficulty,
  }) async {
    emit(Loading());
    try {
    final quiz = await Repository().getQuiz(
    amount: amount,
    category: category,
    difficulty: difficulty,
    );

    emit(QuizSuccess(quiz));

    } catch (e) {
      emit(MainError());
    }
  }

  Future<void> getCategory() async {
    try {
      emit(Loading());

      final category = await Repository().getCategory();

      emit(CategorySuccess(category));
    } catch (e, s) {
      print(e);
      print(s);
    }
  }
}
