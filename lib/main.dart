import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: 'https://njdpzwrtnhzhdknhuske.supabase.co',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im5qZHB6d3J0bmh6aGRrbmh1c2tlIiwicm9sZSI6ImFub24iLCJpYXQiOjE3ODQ4MjEzNDAsImV4cCI6MjEwMDM5NzM0MH0.BmVak7vHqJcRIg9b_ax3bRIe8SdiHGhIzLDedaod6mA',
  );
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(useMaterial3: true).copyWith(
        scaffoldBackgroundColor: Colors.black,
        primaryColor: Colors.deepPurpleAccent,
      ),
      home: const GymHomeScreen(),
    );
  }
}

class GymHomeScreen extends StatelessWidget {
  const GymHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ElioFit Gym Buddy')),
      body: Center(child: Text('Let\'s start your workout, Zoz!', style: TextStyle(color: Colors.white70))),
    );
  }
}
