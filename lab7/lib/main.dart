import 'package:flutter/material.dart';
import 'task1.dart';
import 'task2.dart';
import 'task3.dart';
import 'task4.dart';
import 'task5.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Lab Tasks',
      theme: ThemeData(
        primarySwatch: Colors.pink,
      ),
      
      home: const MainMenuScreen(),
    );
  }
}

class MainMenuScreen extends StatelessWidget {
  const MainMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mobile App Development Lab'),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
             
              _buildTaskButton(
                context,
                'Task 1: Centered Welcome Screen', 
                const WelcomeScreen(),
              ),
              
              _buildTaskButton(
                context,
                'Task 2: Horizontal Scrollable Image Gallery', 
                const GalleryScreen(),
              ),
             
              _buildTaskButton(
                context,
                'Task 3: User Profile Card', 
                const ProfileCardScreen(),
              ),
             
              _buildTaskButton(
                context,
                'Task 4: Login Form with Input Fields and Button', 
                const LoginFormScreen(),
              ),
             
              _buildTaskButton(
                context,
                'Task 5: Product Listing with GridView', 
                const ProductGridScreen(),
              ),
            ],
          ),
        ),
      ),
    );
  }


  Widget _buildTaskButton(
      BuildContext context, String title, Widget destination) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: ElevatedButton(
        onPressed: () {
         
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => destination),
          );
        },
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 15.0),
        ),
        child: Text(title, style: const TextStyle(fontSize: 16)),
      ),
    );
  }
}