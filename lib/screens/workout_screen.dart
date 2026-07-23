import 'package:flutter/material.dart';

class WorkoutScreen extends StatelessWidget {
  const WorkoutScreen({super.key});
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text('ElioFit', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.black,
      ),
      body: Center(
        child: Text(
          'ElioFit System Online\n\n- Active Model: Kimi K2.6\n- Database: Supabase Connected',
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.deepPurpleAccent, fontSize: 18),
        ),
      ),
    );
  }
}
