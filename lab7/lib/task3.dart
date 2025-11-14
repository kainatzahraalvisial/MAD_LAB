import 'package:flutter/material.dart';

class ProfileCardScreen extends StatelessWidget {
  const ProfileCardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Task 3: User Profile Card'),
      ),
      body: Center(
      
        child: Card(
          margin: const EdgeInsets.all(30.0),
          elevation: 10.0, 
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15.0),
          ),
          child: Container(
            padding: const EdgeInsets.all(30.0),
            width: double.infinity, 
            child: const Column(
              mainAxisSize: MainAxisSize.min, 
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
               
                CircleAvatar(
                  radius: 70,
                  backgroundImage: NetworkImage(
                    'https://www.pinterest.com/pin/70228075434837346/', 
                  ),
                  backgroundColor: Colors.white,
                ),
                SizedBox(height: 25),
              
                Text(
                  'Jane Doe',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF003366),
                  ),
                ),
                SizedBox(height: 10),
               
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.0),
                  child: Text(
                    'Flutter Developer. Passionate about UI/UX design and open-source projects.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}