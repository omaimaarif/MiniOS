import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../Home/home.dart';
import '../drawing_page.dart';


class WelcomToArtSection extends StatefulWidget {
  const WelcomToArtSection({super.key});
  @override
  State<WelcomToArtSection> createState() => _WelcomToArtSectionState();
}

class _WelcomToArtSectionState extends State<WelcomToArtSection> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 4)).then((value){
      Navigator.of(context).pushReplacement(
          CupertinoPageRoute(builder: (ctx)=>  const HomePage()));
    });

  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white70,
      body: SizedBox(
        width: double.infinity,
        child: Column(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 180,),
                CircleAvatar(
                  maxRadius: 100,
                  backgroundImage:
                  AssetImage("assets/Panda sveglio del fumetto su un'illustrazione dell'albero _ Vettore Premium.jfif",)

                ),
                SizedBox(height: 150,),
                Text("Starting..",
                    textAlign: TextAlign.center,
                    style:GoogleFonts.aBeeZee(
                      fontWeight: FontWeight.normal,
                      fontSize: 18.0,color:Color(0xFF688382) ,
                    )),

              ],
            ),

            SizedBox(height: 50,),
            SpinKitWanderingCubes
              (
              shape: BoxShape.circle,
              color: Color(0xFF849D9A),
              size: 50.0,
              duration: Duration(milliseconds: 2000),
            ),
          ],
        ),
      ),
    );
  }
}
