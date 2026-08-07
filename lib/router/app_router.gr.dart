// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:auto_route/auto_route.dart' as _i7;
import 'package:collection/collection.dart' as _i10;
import 'package:flutter/material.dart' as _i8;
import 'package:quiz_app/data/model/quiz_model.dart' as _i9;
import 'package:quiz_app/presentation/main/bottom_navigation/bottom_nav_screen.dart'
    as _i2;
import 'package:quiz_app/presentation/main/bottom_navigation/bottom_widgets/answer_list_screen.dart'
    as _i1;
import 'package:quiz_app/presentation/main/bottom_navigation/bottom_widgets/history_screen.dart'
    as _i3;
import 'package:quiz_app/presentation/main/bottom_navigation/bottom_widgets/settings_screen.dart'
    as _i6;
import 'package:quiz_app/presentation/main/main_screen.dart' as _i4;
import 'package:quiz_app/presentation/result_screen/result_screen.dart' as _i5;

/// generated route for
/// [_i1.AnswerListScreen]
class AnswerListRoute extends _i7.PageRouteInfo<AnswerListRouteArgs> {
  AnswerListRoute({
    _i8.Key? key,
    required List<_i9.QuizModel> listQuiz,
    List<_i7.PageRouteInfo>? children,
  }) : super(
         AnswerListRoute.name,
         args: AnswerListRouteArgs(key: key, listQuiz: listQuiz),
         initialChildren: children,
       );

  static const String name = 'AnswerListRoute';

  static _i7.PageInfo page = _i7.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<AnswerListRouteArgs>();
      return _i1.AnswerListScreen(key: args.key, listQuiz: args.listQuiz);
    },
  );
}

class AnswerListRouteArgs {
  const AnswerListRouteArgs({this.key, required this.listQuiz});

  final _i8.Key? key;

  final List<_i9.QuizModel> listQuiz;

  @override
  String toString() {
    return 'AnswerListRouteArgs{key: $key, listQuiz: $listQuiz}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! AnswerListRouteArgs) return false;
    return key == other.key &&
        const _i10.ListEquality<_i9.QuizModel>().equals(
          listQuiz,
          other.listQuiz,
        );
  }

  @override
  int get hashCode =>
      key.hashCode ^ const _i10.ListEquality<_i9.QuizModel>().hash(listQuiz);
}

/// generated route for
/// [_i2.BottomNavScreen]
class BottomNavRoute extends _i7.PageRouteInfo<void> {
  const BottomNavRoute({List<_i7.PageRouteInfo>? children})
    : super(BottomNavRoute.name, initialChildren: children);

  static const String name = 'BottomNavRoute';

  static _i7.PageInfo page = _i7.PageInfo(
    name,
    builder: (data) {
      return const _i2.BottomNavScreen();
    },
  );
}

/// generated route for
/// [_i3.HistoryScreen]
class HistoryRoute extends _i7.PageRouteInfo<void> {
  const HistoryRoute({List<_i7.PageRouteInfo>? children})
    : super(HistoryRoute.name, initialChildren: children);

  static const String name = 'HistoryRoute';

  static _i7.PageInfo page = _i7.PageInfo(
    name,
    builder: (data) {
      return const _i3.HistoryScreen();
    },
  );
}

/// generated route for
/// [_i4.MainScreen]
class MainRoute extends _i7.PageRouteInfo<void> {
  const MainRoute({List<_i7.PageRouteInfo>? children})
    : super(MainRoute.name, initialChildren: children);

  static const String name = 'MainRoute';

  static _i7.PageInfo page = _i7.PageInfo(
    name,
    builder: (data) {
      return const _i4.MainScreen();
    },
  );
}

/// generated route for
/// [_i5.ResultScreen]
class ResultRoute extends _i7.PageRouteInfo<ResultRouteArgs> {
  ResultRoute({
    _i8.Key? key,
    required int correctAnswers,
    required int totalQuestions,
    required String category,
    required String difficulty,
    List<_i7.PageRouteInfo>? children,
  }) : super(
         ResultRoute.name,
         args: ResultRouteArgs(
           key: key,
           correctAnswers: correctAnswers,
           totalQuestions: totalQuestions,
           category: category,
           difficulty: difficulty,
         ),
         initialChildren: children,
       );

  static const String name = 'ResultRoute';

  static _i7.PageInfo page = _i7.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ResultRouteArgs>();
      return _i5.ResultScreen(
        key: args.key,
        correctAnswers: args.correctAnswers,
        totalQuestions: args.totalQuestions,
        category: args.category,
        difficulty: args.difficulty,
      );
    },
  );
}

class ResultRouteArgs {
  const ResultRouteArgs({
    this.key,
    required this.correctAnswers,
    required this.totalQuestions,
    required this.category,
    required this.difficulty,
  });

  final _i8.Key? key;

  final int correctAnswers;

  final int totalQuestions;

  final String category;

  final String difficulty;

  @override
  String toString() {
    return 'ResultRouteArgs{key: $key, correctAnswers: $correctAnswers, totalQuestions: $totalQuestions, category: $category, difficulty: $difficulty}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ResultRouteArgs) return false;
    return key == other.key &&
        correctAnswers == other.correctAnswers &&
        totalQuestions == other.totalQuestions &&
        category == other.category &&
        difficulty == other.difficulty;
  }

  @override
  int get hashCode =>
      key.hashCode ^
      correctAnswers.hashCode ^
      totalQuestions.hashCode ^
      category.hashCode ^
      difficulty.hashCode;
}

/// generated route for
/// [_i6.SettingsScreen]
class SettingsRoute extends _i7.PageRouteInfo<void> {
  const SettingsRoute({List<_i7.PageRouteInfo>? children})
    : super(SettingsRoute.name, initialChildren: children);

  static const String name = 'SettingsRoute';

  static _i7.PageInfo page = _i7.PageInfo(
    name,
    builder: (data) {
      return const _i6.SettingsScreen();
    },
  );
}
