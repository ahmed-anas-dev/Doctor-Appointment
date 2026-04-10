import 'package:flutter/material.dart';

class TextdocComponent extends StatelessWidget {
  const TextdocComponent({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Text("General | RSUD Gatot Subroto",style: TextStyle(fontSize: 12,fontWeight: FontWeight.w500,color: Color.fromRGBO(97, 97, 97, 1)),),
   SizedBox(height: 15,),
   Row(children: [
    Icon(Icons.star,size: 30,color: Colors.amber,),
    Text("4.8 (4.279) reviews",style: TextStyle(fontSize: 12,fontWeight: FontWeight.w500,color: Color.fromRGBO(97, 97, 97, 1)),)
   ],)
    ],);
  }
}