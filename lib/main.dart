import 'package:flutter/material.dart';
import 'package:library_component_audio1/audio_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        fontFamily: 'poppins',
        // Primary Colors
        primarySwatch: Colors.blue,
        primaryColor: Colors.blue,

        // Accent/Secondary Color
        colorScheme: ColorScheme.fromSwatch(accentColor: Colors.orange)
            .copyWith(
              secondary: Colors.orange,
              error: Colors.red,
              surface: Colors.grey[100]!,
              background: Colors.white,
            ),

        // AppBar Theme
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0XFFFBECD6),
          foregroundColor: Color(0XFF301F17),
        ),

        // Other Colors
        scaffoldBackgroundColor: Color(0XFFfdfaf3),
        cardColor: Colors.white,
        dividerColor: Colors.grey[300],
        // Text Theme
        textTheme: const TextTheme(
          headlineLarge: TextStyle(color: Colors.black87),
          bodyLarge: TextStyle(color: Colors.black54),
        ),
      ),
      home: Scaffold(
        appBar: AppBar(title: const Text("Flutter App")),
        body: Center(child: HomePage()),
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              const SizedBox(height: 70),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const AudiobookHomeScreen(),
                    ),
                  );
                },
                child: const Text("Audio Screen"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
