import 'package:flutter/material.dart';

class AnotherNewFolder extends StatefulWidget {
  const AnotherNewFolder({super.key});

  @override
  State<AnotherNewFolder> createState() => _AnotherNewFolderState();
}

class _AnotherNewFolderState extends State<AnotherNewFolder> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
      ),
    );
  }
}
