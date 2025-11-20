import 'package:flutter/material.dart';
import '../main.dart'; // this imports your main.dart where NavigationExample is

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Welcome to iAlert',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.red,
              ),
            ),
            const SizedBox(height: 20),
            IconButton(
              icon: const Icon(Icons.arrow_circle_right, size: 60, color: Colors.red),
              onPressed: () {
                // 👉 Go to your main page (NavigationExample)
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const NavigationExample()),
                );
              },
            ),
            const SizedBox(height: 10),
            const Text(
              'Tap the arrow to continue',
              style: TextStyle(color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
