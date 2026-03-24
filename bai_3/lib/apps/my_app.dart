import 'package:flutter/material.dart';
import '../views/survey_view.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Survey App',
      theme: ThemeData(primarySwatch: Colors.teal),
      home: const SurveyView(),
    );
  }
}