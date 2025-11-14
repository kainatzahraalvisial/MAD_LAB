import 'package:flutter/material.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
   
    return Scaffold(
      appBar: AppBar(
        title: const Text('Task 1: Centered Welcome Screen'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        
        child: Column(
          
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            
            const Text(
              'Welcome to Flutter!',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Color(0xFFF2B2AC), 
              ),
            ),
            const SizedBox(height: 16), 
           
            const Text(
              'This is a simple paragraph of text that introduces application. demonstrates basic text styling and layout app within Flutter app.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                height: 1.5,
                color: Colors.grey,
              ),
            ),
           
          ],
        ),
      ),
      
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(20.0),
        
        child: ElevatedButton(
          onPressed: () {
           
            debugPrint('Get Started pressed!');
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color.fromARGB(255, 17, 61, 19),
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 15),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: const Text(
            'GET STARTED',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}