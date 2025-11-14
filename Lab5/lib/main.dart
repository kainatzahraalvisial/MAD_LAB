import 'package:flutter/material.dart';

void main() => runApp(
   MaterialApp(
    home: MyFirstApp(),
  )
);



class MyFirstApp extends StatelessWidget{
  const MyFirstApp({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: GestureDetector(onTap: (){
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text("Message displayed",style: TextStyle(color: Colors.black),),
                     backgroundColor: Colors.yellow,
                     ));     
                       },
                    child: Text("My Text", style: TextStyle(fontSize: 20, backgroundColor: Colors.yellow,
                    color: Colors.blue),),
                          ),),
                              );
                                }
                                }
