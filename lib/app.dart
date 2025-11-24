import 'package:flutter/material.dart';
import 'features/complete_form/presentation/complete_form_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Complete Form App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const CompleteFormScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}