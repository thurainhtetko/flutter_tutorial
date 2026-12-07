import 'package:flutter/material.dart';
import 'package:tutorial/data/notifier.dart';
import 'package:tutorial/views/pages/welcome_page.dart';
import 'package:tutorial/views/wigete_tree.dart';

void main() {
  runApp(const MyApp());
}

//statefull
//stateless
//setstate

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: isDarkModeNotifier,
      builder: (context, isDarkMode, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            pageTransitionsTheme: const PageTransitionsTheme(
              builders: {
                TargetPlatform.android: FadeForwardsPageTransitionsBuilder(),
              },
            ),
            colorScheme: ColorScheme.fromSeed(
              seedColor: Colors.blue,
              brightness: isDarkMode ? Brightness.dark : Brightness.light,
            ),
          ),
          // home: WigeteTree(),
          home: WelcomePage(),
        );
      },
    );
  }
}
