import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MyButtons extends StatelessWidget {
  // final void Function()? pressedButton;
  final String IconImagePath;
  final String buttonText;
  final void  Function()? onTap;
  var col;
  var colorTest;

   MyButtons(
      {super.key,
  required this.buttonText,
    required this.onTap,
        required this.colorTest,
    required this.col,
  required this.IconImagePath,});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        //Icons
        Container(
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: col,
              borderRadius: BorderRadius.circular(20),
              // boxShadow: [
              //   // BoxShadow(
              //   //     color: Colors.grey.shade200,
              //   //     blurRadius: 6,
              //   //     spreadRadius: 4
              //   // )
              // ]
          ),
          height: 80,
          child: Row(
            children: [
              Center(
                child: GestureDetector(
                  onTap:onTap,
                  child: Image(
                    image: AssetImage(IconImagePath),
                    height: 60,

                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 8,),
        //text
        Text(buttonText,style: GoogleFonts.aBeeZee(
            fontSize: 16, fontWeight: FontWeight.normal,
            color: colorTest
        )
    ,)
      ],
    );
  }
}
