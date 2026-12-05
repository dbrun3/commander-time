import 'package:commander_time/pages/game.dart';
import 'package:commander_time/pages/home.dart';
import 'package:flutter/material.dart';

Future<void> main() async {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = ColorScheme.fromSeed(
      brightness: MediaQuery.platformBrightnessOf(context),
      seedColor: Colors.orange,
    );

    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: colorScheme,
        elevatedButtonTheme: ElevatedButtonThemeData(style: ButtonStyle(elevation: WidgetStatePropertyAll(0))),
        floatingActionButtonTheme: FloatingActionButtonThemeData(elevation: 2),
        dialogTheme: DialogThemeData(backgroundColor: colorScheme.surface),
        timePickerTheme: TimePickerThemeData(backgroundColor: colorScheme.surface),
        cardTheme: CardThemeData(elevation: 0),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const HomeScreen(),
        '/game': (context) => const GameScreen(),
      },
    );
  }
}