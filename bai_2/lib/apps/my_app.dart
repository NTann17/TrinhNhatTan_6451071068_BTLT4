import 'package:bai_2/views/personal_info_form.dart';
import 'package:flutter/material.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Personal Info Form',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: Scaffold(
        body: const ProfileView(),
      ),
    );
  }
}