import 'package:flutter/material.dart';
import 'package:gym_quest_app/core/theme/dark_theme.dart';
import 'package:gym_quest_app/core/theme/light_theme.dart';
import 'package:gym_quest_app/features/auth/presentation/views/login_page.dart';
import 'package:gym_quest_app/features/auth/presentation/views/register_page.dart';
import 'package:gym_quest_app/features/game/views/home_page.dart';

void main() {
  runApp(const GymQuestApp());
}

class GymQuestApp extends StatelessWidget {
  const GymQuestApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gym Quest',
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.dark,
      theme: lightTheme,
      darkTheme: darkTheme,
      restorationScopeId: 'app',
      initialRoute: '/',

      routes: {
        '/': (context) => const LoginPage(),
        '/home': (context) => const HomePage(),
        '/register': (context) => const RegisterPage(),
      },
    );
  }
}
