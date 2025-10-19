import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:os_project/Screens/art_section/drawing_page.dart';
import 'NotePad/constants.dart';
import 'NotePad/main_notpad.dart';
import 'NotePad/models/note_model.dart';
import 'NotePad/simple_bloc_observer.dart';
import 'Screens/Files/files.dart';
import 'Screens/Home/home.dart';
import 'Screens/art_section/welcome/welcome_to_art.dart';
import 'almostEmptyScreens/newFolder.dart';

void main() async {
  await Hive.initFlutter();

  Bloc.observer = SimpleBlocObserver();
  Hive.registerAdapter(NoteModelAdapter());
  await Hive.openBox<NoteModel>(kNotesBox);

  runApp(const MyApp());
}
const Color kCanvasColor = Color(0xfff2f3f7);
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
     debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: WelcomToArtSection(),
      ),
        routes: {
          "home": (context)=> HomePage(),
          "art": (context) => DrawingPage(),
          "WelcomToArtSection": (context)=> WelcomToArtSection(),
          "file": (context)=> Files(),
          "newFolder": (context)=> NewFolderCreated(),
          "note": (context)=> MainNotPad(),
    },
    );

  }
}
