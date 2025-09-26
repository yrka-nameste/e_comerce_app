import 'package:flutter/material.dart';

class CategoryTile extends StatelessWidget{
  final String image;
  const CategoryTile({required this.image});

  @override
  Widget build(BuildContext context) {
    return Container(

      margin: EdgeInsets.only(right: 20.0),
      height: 90,
      width: 90,
      decoration: BoxDecoration(color: Colors.white,
      borderRadius: BorderRadius.circular(20)),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Image.asset(image, height: 50, width: 50, fit: BoxFit.cover,),
          Icon(Icons.arrow_forward_ios),


        ],
      ),
    );
  }

}
