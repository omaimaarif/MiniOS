import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../NotePad/main_notpad.dart';
import '../Screens/Files/files.dart';
import '../Screens/art_section/drawing_page.dart';
import '../tail/buttons/my_buttons_homepage.dart';
import 'anotherNewFolder.dart';

class NewFolderCreated extends StatefulWidget {
  const NewFolderCreated({super.key});

  @override
  State<NewFolderCreated> createState() => _NewFolderCreatedState();
}

class _NewFolderCreatedState extends State<NewFolderCreated> {

  int enterNewFolder=0, exitNewFolder=0, tapNewFolder=0;
  int  renameNewFolder=0;
  //Deleted
 static int deletNewFolder=0;
  static int created =0;
  static int noEmpty=0;

  static final TextEditingController newFolderController = TextEditingController();
  static final TextEditingController anotherFolderController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title:noEmpty<=0 || deletNewFolder>=1?Text('This is empty folder',
        style: GoogleFonts.aBeeZee(
          fontSize: 12,
          color: Colors.grey, fontWeight: FontWeight.normal
        ),):
        Text('One Item',
          style: GoogleFonts.aBeeZee(
            fontSize: 10,
              color: Colors.grey, fontWeight: FontWeight.normal
          ),)

      ),
      body:  InkWell(
        onSecondaryTap: () {
           showContextMenu(context);
        },
        child: Column(
            children: [
              Row(
                children: [
                  created==0 || deletNewFolder>=1?
                  Container(height: 1,
                    width: 1,):
                  InkWell(
                    onDoubleTap: (){
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => AnotherNewFolder()),
                      );
                    },
                    onTap: (){
                      setState(() {
                        tapNewFolder++;
                      });
                    },
                    child: MouseRegion(
                      onEnter: (event){
                        setState(() {
                          enterNewFolder++;
                        });

                      },
                      onExit: (event){
                        setState(() {
                          exitNewFolder++;
                          enterNewFolder=0;
                        });
                      },
                      child: MyButtons(
                          colorTest: Colors.black54,
                          onTap: () {
                            tapNewFolder++;
                          },
                          col: enterNewFolder >= 1 ? Color(0xFFEBECFF)
                              : tapNewFolder >= 1 ? Colors.blueAccent[200] :
                          Colors.transparent,
                          buttonText: newFolderController.text==""?
                          "New folder": renameNewFolder>=1 && tapNewFolder>=1?
                          newFolderController.text
                              :
                          newFolderController.text,
                          IconImagePath: "assets/files.png"),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),

    );

  }
  void showContextMenu(BuildContext context) {
    showModalBottomSheet(
        context: context,
        builder: (BuildContext context) {
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              ListTile(
                title: Text('Refresh/Undo delete'),
                onTap: () {
                  setState(() {
                    deletNewFolder=0;
                    enterNewFolder=0; tapNewFolder=0; exitNewFolder=0;
                  });
                  Navigator.pop(context);
                },
              ),
              ListTile(
                title: Text('Create Folder'),
                onTap: () {
                  showDialog(context: context,
                      builder: (context) => AlertDialog(
                          backgroundColor: Colors.white70,
                          elevation: 0,
                          actions: [
                            ElevatedButton(onPressed: (){
                              setState(() {
                                  created++;
                                  noEmpty++;
                                Navigator.pop(context);

                              });
                            },
                                child: Text("Okay", style: TextStyle(
                                    color: Colors.blueGrey
                                ),))
                          ],
                          content:TextFormField(
                            controller: newFolderController,
                            decoration: InputDecoration(
                              hintText: "The name of the folder",
                            ),
                          )
                      ));
                },
              ),
              ListTile(
                title: Text('Rename'),
                onTap: () {
               if(tapNewFolder>=1){
                    renameNewFolder++;
                  }


                  renameNewFolder>=1 && tapNewFolder>=1?
                  showDialog(context: context,
                      builder: (context) => AlertDialog(
                          backgroundColor: Colors.white70,
                          elevation: 0,
                          actions: [
                            ElevatedButton(onPressed: (){
                              setState(() {
                                Navigator.pop(context);
                              });

                            },
                                child: Text("Okay", style: TextStyle(
                                    color: Colors.blueGrey
                                ),))
                          ],

                          content:TextFormField(
                            maxLength: 20,
                            maxLines: 2,
                            controller: newFolderController,
                            decoration: InputDecoration(
                              hintText: "Rename folder",
                            ),

                          )
                      ))
                      : Navigator.of(context).pop();

                },
              ),
              ListTile(
                title: Text('Delete'),
                onTap: () {
                  showDialog(context: context,
                      builder: (context) => AlertDialog(
                        backgroundColor: Colors.white70,
                        elevation: 0,
                        content:   Text("Are you sure to delete this Item?"),
                        actions: [
                          Row(
                            children: [
                              ElevatedButton(onPressed: (){
                                setState(() {
                               if(tapNewFolder>=1){
                                    deletNewFolder++;
                                  }
                                });
                                Navigator.pop(context);
                              },
                                  child: Text("Yes", style: TextStyle(
                                      color: Colors.blueGrey
                                  ),)),
                              SizedBox(width: 70,),

                              ElevatedButton(onPressed: (){
                                Navigator.pop(context);
                              },
                                  child: Text("No", style: TextStyle(
                                      color: Colors.blueGrey
                                  ),))
                            ],
                          )
                        ],
                      ));
                },
              ),
            ],
          );
        });
  }

}
