import 'package:flutter/material.dart';

class RecevComponent extends StatelessWidget {
final text1;
final text2;
final bool isSelected;
final VoidCallback ontap;
RecevComponent({required this.text1,required this.text2,required this.isSelected,required this.ontap});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: GestureDetector(
        onTap: ontap,
        child: Container(
          decoration: BoxDecoration(
            color: isSelected?Colors.grey:Colors.white,
            border: Border.all(color: Colors.grey),
        
            borderRadius: BorderRadius.circular(35),
          ),
          width: 70,
          height: 90,
          child: Column(
            //crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 10),
              Text(text1, style: TextStyle(fontSize: 16,)),
              SizedBox(height: 20),
              Text(text2,style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
            ],
          ),
        ),
      ),
    );
  }
}
