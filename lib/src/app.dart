import 'package:flutter/material.dart';

import 'features/study/data/local_berea_service.dart';
import 'features/study/presentation/study_page.dart';

class TzurApp extends StatelessWidget {
  const TzurApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'TZUR',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF315B52),
        scaffoldBackgroundColor: const Color(0xFFF7F5EF),
        inputDecorationTheme: const InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(18)),
            borderSide: BorderSide.none,
          ),
        ),
      ),
      home: StudyPage(service: LocalBereaService()),
    );
  }
}
