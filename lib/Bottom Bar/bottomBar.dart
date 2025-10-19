import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:os_project/Screens/Files/files.dart';
import 'package:os_project/tail/list/my_list_tile.dart';
import '../NotePad/main_notpad.dart';
import '../Screens/art_section/drawing_page.dart';
import '../Time/time_picker.dart';

class NaviBottomBar extends StatefulWidget {
  const NaviBottomBar({super.key});

  @override
  State<NaviBottomBar> createState() => _NaviBottomBarState();
}
class _NaviBottomBarState extends State<NaviBottomBar> {
  int enterCounr = 0, exitCount = 0, countInput = 0, countOut = 0, inkTapPaint = 0, inkTapFile = 0, inkExitFile = 0;
  int windowPressed = 0, windowExit = 0;
  int taskBarFile = 0, endTaskBaeFile = 0;
  int taskBarNotePad=0, entertaskBarNotePad=0, endtaskBarNotePad=0;

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      height: 40,
      elevation: 0,
      backgroundColor: Color(0xFF2B3941),
      destinations: [
        InkWell(

          onTap: () {
            showModalBottomSheet(
              elevation: 0,
              backgroundColor: Colors.black12,
                context: context,
                builder: ((context) {
                  return Container(
                    padding: EdgeInsets.only(right: 10, left: 10, top: 10),
                    child: Row(children: [

                      Column(children: [
                        Text("Recent added",style: TextStyle(color: Colors.white),),
                        SizedBox(height: 10,),

                        InkWell(
                          onTap: (){
                            setState(() {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (context) => DrawingPage()),
                              );
                            });
                          },
                          child: MyListTile(
                            colList: Colors.transparent,
                              ImageIconPath: "assets/3d-casual-life-color-palette-and-brush.png",
                              tileName: "Paint",
                              height_tile: 60,
                              height_image: 25),
                        ),

                        InkWell(
                          onTap: (){
                            setState(() {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (context) => MainNotPad()),
                              );
                            });
                          },
                          child: MyListTile(
                              colList: Colors.transparent,
                              ImageIconPath: "assets/3d-casual-life-drawing-pin-1.png",
                              tileName: "NotePad",
                              height_tile: 60,
                              height_image: 25),
                        )

                      ],),
                      Column(children: [
                      ],),

                    ],),

                  );
                }));
          },
          child: MouseRegion(
              onEnter: (event) {
                setState(() {
                  windowPressed++;
                });
              },
              onExit: (event) {
                setState(() {
                  windowExit++;
                  windowPressed = 0;
                });
              },
              child: windowPressed >= 1
                  ? Image(image: AssetImage("assets/blueWindows.png"),height: 30,)
                  : Image(
                      image: AssetImage("assets/windows.png"),height: 30,
                    )),
        ),
        // Container(
        //   height: 40,
        //   color: Colors.white,
        //   child: Row(
        //     children: [
        //       Icon(Icons.search),
        //       Text(
        //         "Type here to search    ",
        //         style: GoogleFonts.aBeeZee(
        //             fontSize: 15, fontWeight: FontWeight.normal),
        //       )
        //     ],
        //   ),
        // ),
        MouseRegion(
          onEnter: (press) {
            setState(() {
              taskBarFile++;
            });
          },
          onExit: (press) {
            setState(() {
              endTaskBaeFile++;
              taskBarFile = 0;
            });
          },
          child: InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Files()),
                );

              },
              child: Container(
                color: taskBarFile >= 1 ? Colors.white30 : Colors.transparent,
                child: Image(
                    image: AssetImage("assets/icons8-file-explorer-48.png"),height: 30,),
              )),

        ),
        MouseRegion(
          onEnter: (press) {
            setState(() {
              entertaskBarNotePad++;
            });
          },
          onExit: (press) {
            setState(() {
              endtaskBarNotePad++;
              entertaskBarNotePad = 0;
            });
          },
          child: InkWell(
            onTap: (){
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => MainNotPad()),
              );
            },
              child: Container(
                  color: entertaskBarNotePad >= 1 ? Colors.white30 : Colors.transparent,
                  child: Image
                    (image: AssetImage("assets/3d-casual-life-drawing-pin-1.png"),height: 30,))),
        ),
        Image(image: AssetImage("assets/icons8-microsoft-store-48.png"),height: 30,),
        Container(), Container(), Container(), Container(), Container(), Container(),
        Container(width: 500,),
        Container(width: 45,),
        Container(width: 45,), Container(width: 45,), Container(width: 45,),
        Container(width: 45,),


        Container(
            child: Image(
              image: AssetImage("assets/charge-50.png"), height: 23,)),
        Container(
            child: Image(
              image: AssetImage("assets/wi-fi-48.png"), height: 23,)),
        Container(
          child: Image(
            image: AssetImage("assets/voice-50.png"), height: 23,)),
        Container(
          color: Colors.transparent,
          child: TimePicker(),
        ),
      ],
    );
  }
}


