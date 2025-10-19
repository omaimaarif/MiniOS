
import 'package:flutter/material.dart';
import 'package:os_project/Screens/art_section/custom_paint/rectangle.dart';
import 'package:os_project/Screens/art_section/custom_paint/triangle.dart';
import 'circle.dart';
import 'curves.dart';
import 'line.dart';

class Homecustomshape extends StatefulWidget {
  Homecustomshape({Key? key}) : super(key: key);

  @override
  _HomecustomshapeState createState() => _HomecustomshapeState();
}

class _HomecustomshapeState extends State<Homecustomshape> with TickerProviderStateMixin {
  TabController? controller;

  List<String> tabLabels = [
    'Line',
    'Circle',
    'Rectangle',
    'Triangle',
    'Curves',
  ];

  List<Widget> tabPages = [
    LinePage(),
    CirclePage(),
    RectanglePage(),
    TrianglePage(),
    CurvesPage(),

  ];

  @override
  void initState() {
    super.initState();
    controller = TabController(vsync: this, length: tabLabels.length);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: Colors.blue,
      appBar: AppBar(
        title: Text('Custom Paint Basics'),
        bottom: TabBar(
          isScrollable: true,
          controller: controller,
          tabs: [for (String label in tabLabels) Tab(text: label)],
        ),
      ),
      body: TabBarView(
        controller: controller,
        children: [for (Widget page in tabPages) page],
      ),
    );
  }
}