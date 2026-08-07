import 'package:flutter/material.dart';
import 'package:quiz_app/presentation/main/main_screen.dart';
import 'package:quiz_app/router/app_router.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  final _appRouter = AppRouter();
  runApp(MaterialApp.router(
    routerConfig: _appRouter.config(),
    builder: (context,  child) {
      return child!;
    },

  ));
}
