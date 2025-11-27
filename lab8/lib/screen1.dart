
import 'package:flutter/material.dart';


class Screen1 extends StatelessWidget{
  const Screen1({super.key});

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: Text("Screen 1",
        style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
      ),
      body:Center(
        child: ElevatedButton(
          onPressed: (){
            Navigator.pushNamed(context, '/Screen2');
          },
          child: Text("Go to screen 2")
        )

      )

    );

  }
}