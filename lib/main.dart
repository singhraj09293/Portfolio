import 'package:flutter/material.dart';
import 'package:portfolio/core/app_shell.dart';
import 'package:portfolio/core/theme/app_colors.dart';
import 'package:portfolio/core/theme/app_theme.dart';
import 'package:portfolio/features/code/code_screen.dart';
import 'package:portfolio/features/home/hero_screen.dart';
import 'package:portfolio/widgets/app_pill.dart';
import 'package:portfolio/widgets/stiker.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.theme, home: CodeScreen());
  }
}
