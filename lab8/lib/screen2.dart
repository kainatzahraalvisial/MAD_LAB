import 'package:flutter/material.dart';

class Screen2 extends StatelessWidget{
  const Screen2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Screen 2",
      style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
      ),
      ),
      body:Center(
        child: ElevatedButton(
          onPressed: (){
            Navigator.pop(context);
          },
          child: Text('Back'),),
      )
    );
  }
}