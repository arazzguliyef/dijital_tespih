import 'package:flutter/material.dart';
import 'core/app_colors.dart';
import 'core/app_strings.dart';
import 'screens/zikirmatik_screen.dart';

void main() {
  runApp(const ZikirmatikApp());
}

class ZikirmatikApp extends StatelessWidget {
  const ZikirmatikApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppStrings.appName,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: AppColors.background,
        useMaterial3: true,
        fontFamily: 'Roboto',
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.transparent,
          elevation: 0,
          centerTitle: true,
        ),
      ),
      home: const ZikirmatikScreen(),
    );
  }
}
