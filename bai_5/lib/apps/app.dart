import 'package:bai_5/views/register_view.dart';
import 'package:flutter/material.dart';

class AccountRegistrationApp extends StatelessWidget {
  const AccountRegistrationApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Đăng ký tài khoản',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
        inputDecorationTheme: const InputDecorationTheme(
          border: OutlineInputBorder(),
        ),
      ),
      home: const RegisterView(),
    );
  }
}
