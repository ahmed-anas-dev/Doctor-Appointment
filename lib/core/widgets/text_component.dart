import 'package:flutter/material.dart';

class TextComponent extends StatelessWidget {
  final String text;
  final double size;
  final Color color;
  final  weight;

  TextComponent({required this.text,required this.size,required this.color,required this.weight});

  @override
  Widget build(BuildContext context) {
    return Text(text,style: TextStyle(fontSize: size,fontWeight: weight,color:color ),);
  }
}