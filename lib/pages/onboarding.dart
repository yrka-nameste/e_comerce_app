import 'package:e_commerce_app/pages/home_page.dart';
import 'package:flutter/material.dart';

class Onboarding extends StatefulWidget{
  const Onboarding({super.key});

  @override
  State<Onboarding> createState() =>_OnboardingState();

}

class _OnboardingState extends State<Onboarding>{

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 254, 254, 254),
      body: Container(
        margin: EdgeInsets.only(top: 50.0),
        child: Column(

          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset("assets/images/headphone.png"),
            Padding(
              padding: const EdgeInsets.only(left: 20.0),
              child: Text("Explore\nThe Best\nProducts",
              style: TextStyle(color: Colors.black, fontSize: 40.0, fontWeight: FontWeight.bold),),
            ),
            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [

                GestureDetector(
                  onTap: (){Navigator.push(context, MaterialPageRoute(builder: (context)=>HomePage()));},
                  child: Container(
                    margin: const EdgeInsets.only(right: 20.0, bottom: 60.0),
                    padding: EdgeInsets.all(20),
                    decoration: BoxDecoration(color: Colors.black, borderRadius: BorderRadius.circular(20)),// что бы был круг тут можно использовать shape: BoxShape.circle
                    child:
                    Text("Next",
                      style: TextStyle(color: Colors.white, fontSize: 40.0, fontWeight: FontWeight.bold),),
                  ),
                ),
              ],
            ),

          ],
        ),

      ),
    );
  }


}