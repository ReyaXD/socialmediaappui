import 'package:flutter/material.dart';
// FIX 1: Import the real HomeScreen from its separate file.
import 'package:social_media_app/screen/home_screen.dart';

// The main() function is the entry point for your application.
void main() {
  // runApp() inflates the given widget and attaches it to the screen.
  runApp(const MyApp());
}

// MyApp is the root widget of your application.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Social App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // Using the pink theme from your more advanced screen
        primarySwatch: Colors.pink,
        visualDensity: VisualDensity.adaptivePlatformDensity,
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.pink,
          foregroundColor: Colors.white,
        ),
      ),
      // The 'home' property now correctly finds the advanced HomeScreen
      // from the imported file.
      home: const HomeScreen(userName: "Rhealyn Toyado"),
    );
  }
}

// FIX 2: The old, simple HomeScreen class has been deleted from this file.
// This resolves the error and ensures the correct screen is used.
