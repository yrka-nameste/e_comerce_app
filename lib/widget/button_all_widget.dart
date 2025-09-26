import 'package:e_commerce_app/widget/support_widget.dart';
import 'package:flutter/material.dart';

class ButtonAllWidget extends StatelessWidget{
  const ButtonAllWidget({super.key});


  @override
  Widget build(BuildContext context) {
    return Container(

      //margin: EdgeInsets.only(right: 20.0),
      padding: EdgeInsets.zero,
      height: 100,
      width: 70,
      decoration: BoxDecoration(color: Color(0xFFfd6f3e),
      borderRadius: BorderRadius.circular(20)),
      child: Center(child: Text("All", style: AppWidget.whightTextFieldstyle(),),),

      );
  }

}
