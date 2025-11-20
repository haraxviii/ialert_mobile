import 'package:flutter/material.dart';
import 'package:frontend_flutter/pages/home_page.dart';
import 'pages/welcome_page.dart'; 
import 'pages/form_page.dart';


// this imports your main.dart where NavigationExample is



void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'iAlert',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.red),
        useMaterial3: true,
      ),
      home: const WelcomePage(),
    );
  }
}

class NavigationExample extends StatefulWidget {
  const NavigationExample({super.key});

  @override
  State<NavigationExample> createState() => _NavigationExampleState();
}

class _NavigationExampleState extends State<NavigationExample> {
  int currentPageIndex = 1;

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text('iAlert'),
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
      ),

        
      bottomNavigationBar: NavigationBar(
  selectedIndex: currentPageIndex,
  onDestinationSelected: (int index) {
    setState(() {
      currentPageIndex = index;
    });
  },
  destinations: const [
    NavigationDestination(
      icon: Icon(Icons.home_outlined),
      selectedIcon: Icon(Icons.home),
      label: 'Home',
    ),
    NavigationDestination(
      icon: Icon(Icons.description_outlined),
      selectedIcon: Icon(Icons.description),
      label: 'Form',
    ),
    
    NavigationDestination(
      icon: Icon(Icons.person_outline),
      selectedIcon: Icon(Icons.person),
      label: 'Profile',
    ),
  ],
),


      // The pages for each tab
     body: IndexedStack(
  index: currentPageIndex,
  children: [
    
    const HomePage(),
    const FormPage(),


    Center(child: Text('👤 Profile Page')),
  ],
),


    );
  }
}
