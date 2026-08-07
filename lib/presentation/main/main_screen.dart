import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quiz_app/data/model/category_model.dart';
import 'package:quiz_app/presentation/main/cubit/main_cubit.dart';
import 'package:quiz_app/presentation/main/widgets/button_start.dart';
import 'package:quiz_app/presentation/main/widgets/category_dropdown.dart';
import 'package:quiz_app/presentation/main/widgets/difficulty_dropdown.dart';
import 'package:quiz_app/presentation/main/widgets/quiz_amount_slider.dart';
import 'package:quiz_app/router/app_router.gr.dart';

@RoutePage()
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  final sliderNotifier = ValueNotifier<double>(1);
  final cubit = MainCubit()..getCategory();
  CategoryModel? selectedCategory;

  final List<String> difficultyList = ['easy', 'medium', 'hard'];
  String? selectedDifficulty;


  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            'Quiz',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
        ),
        body: Center(
          child: BlocConsumer<MainCubit, MainState>(
            bloc: cubit,
            listener: (context, state) {
              if (state is QuizSuccess) {
                final quiz = state.quizList;
                context.router.push(AnswerListRoute(listQuiz: quiz));
              }
            },
            builder: (BuildContext context, MainState state) {
              if (state is Loading) {
                return Center(child: CircularProgressIndicator());
              }
              return Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  //Logo
                  Image.asset(
                    'assets/images/logo.png',
                    width: 120,
                    height: 120,
                  ),
                  SizedBox(height: 20),
                  //Slider
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 68),
                    child: QuestionAmountSlider(notifier: sliderNotifier),
                  ),

                  //Dropdown

                  // Dropdown
                  if (state is CategorySuccess) ...[
                    CategoryDropdown(
                      categories: state.categoryList,
                      selectedCategory: selectedCategory,
                      onChanged: (value) {
                        setState(() {
                          selectedCategory = value;
                        });
                      },
                    ),

                    const SizedBox(height: 20),

                    DifficultyDropdown(
                      difficulties: difficultyList,
                      selectedDifficulty: selectedDifficulty,
                      onChanged: (value) {
                        setState(() {
                          selectedDifficulty = value;
                        });
                      },
                    ),
                  ],

                  //Start Button
                  SizedBox(height: 20),
                  Center(
                    child: StartButton(
                      onPressed: () {
                        cubit.getQuiz(
                          amount: sliderNotifier.value.round(),
                          category: selectedCategory?.id ?? 9,
                          difficulty: selectedDifficulty,
                        );
                      },
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
