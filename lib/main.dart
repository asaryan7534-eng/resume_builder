import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:resume_builder/screens/home_screen.dart';
import 'package:resume_builder/services/storage_service.dart';

void main() {
  runApp(const ResumeBuilderApp());
}

class ResumeBuilderApp extends StatelessWidget {
  const ResumeBuilderApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<ResumeStorageService>(
      create: (_) => ResumeStorageService(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Resume Builder',
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        ),
        home: const HomeScreen(),
      ),
    );
  }
}
