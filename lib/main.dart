import 'package:flutter/material.dart';
import 'screen/home_page.dart';

void main() {
  runApp(const RMUTRApp());
}

class RMUTRApp extends StatelessWidget {
  const RMUTRApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'RMUTR Activities',
      theme: ThemeData(
        // 
        primaryColor: const Color.fromARGB(255, 243, 172, 220), // 
        scaffoldBackgroundColor: const Color.fromARGB(255, 233, 180, 241), // 
        appBarTheme: const AppBarTheme(
          backgroundColor: Color.fromARGB(255, 239, 125, 203), // 
          foregroundColor: Color.fromARGB(255, 236, 212, 230),       // 
          elevation: 2,
          centerTitle: true,
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: Color.fromARGB(255, 221, 163, 232), // 
        ),
        colorScheme: ColorScheme.fromSwatch().copyWith(
          secondary: const Color.fromARGB(255, 247, 134, 215), // 
        ),
      ),
      home: const HomePage(),
    );
  }
}
