import 'package:flutter/material.dart';
import 'speechScreen.dart';

class App extends StatelessWidget{
  final bgColor = const Color(0xFFDAE0E2);

  @override
  Widget build(BuildContext context){
    return MaterialApp(
        title:'Voice Line',
        debugShowCheckedModeBanner: false,
        home: SpeechScreen()
    );
  }
}