import 'package:flutter/material.dart';

class ButtonComponent extends StatelessWidget {
final String text;
//final heigh;
ButtonComponent(this.text);
  @override
  Widget build(BuildContext context) {
    final hei=MediaQuery.of(context).size.height;

    return 
       Padding(
        padding: const EdgeInsets.symmetric(horizontal: 0),
        child: Container(
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
          color: Color.fromRGBO(36, 124, 255, 1),

          ),
          height: hei*.07,
          width: double.infinity,
        child: Text(text,style: TextStyle(fontSize: 16,fontWeight: FontWeight.w600,color: Color.fromRGBO(255, 255, 255, 1)),),
        ),
        
      );
    
  }
}