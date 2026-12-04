import 'package:flutter/material.dart';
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
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.teal,
          brightness: Brightness.dark,
        ),
      ),
      home: WigeteTree(),
    );
  }
}
