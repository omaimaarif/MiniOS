import 'package:flutter/material.dart';
import 'package:flutter/src/foundation/key.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:os_project/NotePad/views/widgets/add_note_bottom_sheet.dart';
import 'package:os_project/NotePad/views/widgets/notes_view_body.dart';
import 'package:os_project/Screens/Home/home.dart';



class NotesView extends StatelessWidget {
  const NotesView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Notes",
        style: GoogleFonts.aBeeZee(
          fontSize: 29, color: Colors.grey
        ),),
        backgroundColor: Colors.transparent,
       actions: [
         IconButton(onPressed: (){
           Navigator.push(
             context,
             MaterialPageRoute(builder: (context) => HomePage()),
           );
         },
             icon: Icon(Icons.arrow_forward_ios))
       ],
      ),
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: false,
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blueGrey[300],
        onPressed: () {
          showModalBottomSheet(
              isScrollControlled: true,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              context: context,
              builder: (context) {
                return  AddNoteBottomSheet();
              });
        },
        child:  Icon(Icons.add, color: Colors.white,),
      ),
      body: NotesViewBody(),
    );
  }
}
