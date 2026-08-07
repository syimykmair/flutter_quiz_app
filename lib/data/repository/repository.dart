import 'package:dio/dio.dart';
import 'package:quiz_app/data/model/category_model.dart';
import 'package:talker_dio_logger/talker_dio_logger_interceptor.dart';

import '../model/quiz_model.dart';

class Repository {
  Dio getDio() {
    final dio = Dio();
    dio.interceptors.add(TalkerDioLogger());
    return dio;
  }

  Future<List<QuizModel>> getQuiz({int amount = 3, int category =22,String? difficulty }) async {
    final dio = getDio();
    final response = await dio.get(
      'https://opentdb.com/api.php?amount=$amount&category=$category&difficulty=$difficulty&type=multiple',
    );
    final list = response.data['results'] as List;
    final List<QuizModel> quizList = list
        .map((e) => QuizModel.fromJson(e))
        .toList();
    return quizList;
  }

  Future<List<CategoryModel>> getCategory() async {
    final dio = getDio();
    final response =
    await dio.get('https://opentdb.com/api_category.php');
    final list = response.data['trivia_categories'] as List;
    final List<CategoryModel> categoryList = list.map((e) => CategoryModel.fromJson(e)).toList();
    return categoryList;
  }
}
