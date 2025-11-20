import 'package:flutter/material.dart';
// this imports your main.dart where NavigationExample is


class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Center(
      child:  Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      const Text(
        'Welcome to iAlert 🚨',
        style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
      ),
      const SizedBox(height: 40),
      // Big Panic Button
      ElevatedButton(
       onPressed: () {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text('🚨 Panic alert sent!')),
  );
},
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.red,
          padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 80),
          shape: const CircleBorder(),
          elevation: 8,
        ),
        child: const Text(
          'PANIC',
          style: TextStyle(fontSize: 22, color: Colors.white),
        ),
      ),
      const SizedBox(height: 30),
      // Instructions below button
      const Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.0),
        child: Card(
          elevation: 3,
          child: Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              'How to use the Alert System:\n\n'
              '1. Press the red Panic Button to send an alert.\n'
              '2. Your current location will be sent automatically.\n'
              '3. You can also fill out the form for more details.\n\n'
              '⚠️ Note: Do not press the Panic Button for fun.',
              style: TextStyle(fontSize: 16),
            ),
          ),
        ),
      ),
    ],
  ),
    ),
);

  }
}
