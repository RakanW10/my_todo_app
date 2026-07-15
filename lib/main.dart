import 'package:flutter/material.dart';

import 'package:my_todo_app/core/presentation/app_router.dart';
import 'package:my_todo_app/core/presentation/theme/app_colors.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: AppColors.lightTheme,
      darkTheme: AppColors.darkTheme,
      themeMode: ThemeMode.light,
      routerConfig: AppRouter.routerConfig(),
    );
  }
}
