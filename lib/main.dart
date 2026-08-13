import 'package:flutter/material.dart';
import 'package:quiz_app/quize_page.dart';

void main() {
  runApp(const KnowMoreApp());
}

class KnowMoreApp extends StatelessWidget {
  const KnowMoreApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'KnowMore',
      home: const QuizPage(),
    );
  }
}