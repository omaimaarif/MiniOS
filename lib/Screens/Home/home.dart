import 'dart:io';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:image_picker/image_picker.dart';
import 'package:os_project/tail/buttons/my_buttons_homepage.dart';
import '../../Bottom Bar/bottomBar.dart';
import '../../NotePad/main_notpad.dart';
import '../../almostEmptyScreens/newFolder.dart';
import '../Files/files.dart';
import '../art_section/drawing_page.dart';


class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}
class _HomePageState extends State<HomePage> {

  int enterCounr = 0, exitCount = 0,countInput = 0, countOut = 0,inkTapPaint = 0, inkTapFile = 0, inkExitFile = 0;
  static File _selectedImage = File('assets/1.jfif');
  int windowPressed=0, windowExit=0;
  int taskBarFile=0, endTaskBaeFile=0;
  int enterNewFolder=0, exitNewFolder=0, tapNewFolder=0;
  int renameFile=0,  renamePaint=0,  renameNotPad=0,  renameNewFolder=0;
  int pointertapNewFolder=0;
  int createdNEqualOne=0;
 int tapNotePad=0, enterNotePad=0, exitNotePad=0, renameNotePad=0;
  //Deleted
     static int deleteFile=0,deletePaint=0, deletNewFolder=0;
  static int created=0;

  final TextEditingController textController = TextEditingController();
  final TextEditingController renameController = TextEditingController();
  final TextEditingController paintController = TextEditingController();
  final TextEditingController newFolderController = TextEditingController();
  final TextEditingController notePadController = TextEditingController();



  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
          bottomNavigationBar:NaviBottomBar(),
          body:
          GestureDetector(
            onSecondaryTap: () {
              showContextMenu(context);
            },
            child: Container(
                decoration: BoxDecoration(
                    image: DecorationImage(
                        image: FileImage(_selectedImage),
                        fit: BoxFit.cover
                    )

                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        deleteFile>=1?
                            Container(height: 1,):
                        InkWell(
                          onDoubleTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => Files()),
                            );
                          },
                          child: MouseRegion(
                            onEnter: (event) =>
                            {
                              setState(() {
                                countInput++;
                              })
                            },
                            onExit: (event) =>
                            {
                              setState(() {
                                countOut++;
                                countInput = 0;
                              })
                            },

                            child: MyButtons(
                              colorTest: Colors.white,
                                onTap: () {
                                 setState(() {
                                   inkTapFile++;
                                 });
                                },
                                col: countInput >= 1 ? Color(0xFFEBECFF)
                                    : inkTapFile >= 1 ? Colors.blueAccent[200]
                                    : Colors.transparent,

                                buttonText: renameFile>=1?renameController.text:
                                "Files",
                                IconImagePath: "assets/files.png"),
                          ),

                        ),

                        deletePaint>=1?
                            Container(height: 1,):
                        InkWell(
                          onDoubleTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => DrawingPage()),
                            );
                          },
                          child: MouseRegion(
                            onEnter: (event) =>
                            {
                              setState(() {
                                enterCounr++;
                              })
                            },
                            onExit: (event) =>
                            {
                              setState(() {
                                exitCount++;
                                enterCounr = 0;
                              })
                            },
                            child: MyButtons(
                              colorTest: Colors.white,
                                onTap: () {
                                  setState(() {
                                    inkTapPaint++;
                                  });
                                },
                                col: enterCounr >= 1 ? Color(0xFFEBECFF)
                                    : inkTapPaint>= 1 ? Colors.blueAccent[200] :
                                Colors.transparent,
                                buttonText:renamePaint>=1? paintController.text:
                                    "Paint",
                                IconImagePath: "assets/3d-casual-life-color-palette-and-brush.png"),
                            
                          ),
                        ),
                        InkWell(
                          onDoubleTap: () {
                            Navigator.push(context, MaterialPageRoute(builder: (context) => MainNotPad()),
                            );
                          },
                          child: MouseRegion(
                            onEnter: (event) =>
                            {
                            setState(() {
                            enterNotePad++;
                            })},
                            onExit: (event) =>
                            {
                            setState(() {
                            exitNotePad++;
                            enterNotePad=0;
                            })
                            },
                            child: MyButtons(
                                colorTest: Colors.white,
                                onTap: () {
                                  setState(() {
                                    tapNotePad++;
                                  });
                                },
                                col:enterNotePad >= 1 ? Color(0xFFEBECFF)
                                    : tapNotePad>= 1 ? Colors.blueAccent[200] :
                                Colors.transparent,

                                buttonText:renameNotePad>=1? notePadController.text:
                                "NotePad",
                                IconImagePath: "assets/3d-casual-life-drawing-pin-1.png"),

                          ),
                        ),

                         created==0 || deletNewFolder>=1?
                      Container(height: 1,
                       width: 1,):
                         InkWell(
                         onDoubleTap: (){
                           Navigator.push(
                             context,
                             MaterialPageRoute(builder: (context) => NewFolderCreated()),
                           );
                         },
                         onTap: (){
                           setState(() {
                             tapNewFolder++;
                             pointertapNewFolder++;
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
                               colorTest: Colors.white,
                               onTap: () {},
                               col: enterNewFolder >= 1 ? Color(0xFFEBECFF)
                                   : tapNewFolder >= 1 ? Colors.blueAccent[200] :
                               Colors.transparent,
                               buttonText: textController.text==""?
                                   "New folder": renameNewFolder>=1 && pointertapNewFolder>=1?
                                   newFolderController.text
                                   :
                               textController.text,
                               IconImagePath: "assets/files.png"),
                         ),
                       ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),

    );
  }
  Future _pickImageFromGallery() async{

    final retunedImage=await ImagePicker().pickImage(source: ImageSource.gallery);

    setState(() {
      _selectedImage= File(retunedImage!.path);
    });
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
                  deletePaint=0;
                  inkTapFile=0;
                  deleteFile=0;
                  inkTapPaint=0;inkExitFile=0;
                  enterNewFolder=0; tapNewFolder=0; exitNewFolder=0;
                  tapNotePad=0; enterNotePad=0; exitNotePad=0;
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
                          Navigator.pop(context);

                        });
                      },
                          child: Text("Okay", style: TextStyle(
                            color: Colors.blueGrey
                          ),))
                        ],

                        content:TextFormField(
                          controller: textController,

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
                  if(inkTapFile>=1){
                    renameFile++;
                  }
                  else if(tapNewFolder>=1){
                    renameNewFolder++;
                  }
                  else if(inkTapPaint>=1){
                    renamePaint++;

                  }
                  else if(tapNotePad>=1){
                    renameNotePad++;

                  }

                  inkTapFile>=1 && renameFile>=1?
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
                            controller: renameController,
                            decoration: InputDecoration(
                              hintText: "Rename folder",
                            ),

                          )
                      )):

                      inkTapPaint>=1 && renamePaint>=1?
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
                                  controller: paintController,
                                  decoration: InputDecoration(
                                    hintText: "Rename folder",
                                  ),
                              )
                          )):
                      renameNotePad>=1 && tapNotePad>=1?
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
                                controller: notePadController,
                                decoration: InputDecoration(
                                  hintText: "Rename folder",
                                ),


                              )
                          )):       renameNewFolder>=1 && tapNewFolder>=1?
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
                title: Text('Change Background'),
                onTap: () {
                  _pickImageFromGallery();
                  Navigator.pop(context);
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

                                    if (inkTapFile >= 1) {
                                      deleteFile++;
                                    } else if (inkTapPaint >= 1) {
                                      deletePaint++;
                                    }
                                    else if(tapNewFolder>=1){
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






