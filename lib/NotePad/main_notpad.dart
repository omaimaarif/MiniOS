import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:os_project/NotePad/views/notes_view.dart';

import 'cubits/notes_cubit/notes_cubit.dart';

class MainNotPad extends StatelessWidget {
  const MainNotPad({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => NotesCubit(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home:  NotesView(),
      ),
    );
  }
}
