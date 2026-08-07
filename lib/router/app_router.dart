import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:quiz_app/router/app_router.gr.dart';

@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: AnswerListRoute.page),
    AutoRoute(page: ResultRoute.page),
    AutoRoute(page: BottomNavRoute.page, initial: true, children: [
      AutoRoute(page: MainRoute.page),
      AutoRoute(page: SettingsRoute.page),
      AutoRoute(page: HistoryRoute.page)
    ])

  ];
}
