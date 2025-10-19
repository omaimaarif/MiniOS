import 'package:flutter/material.dart';
import 'package:os_project/Screens/Home/home.dart';
import 'package:sidebarx/sidebarx.dart';
import '../../tail/buttons/my_buttons_homepage.dart';

class Files extends StatefulWidget {
  const Files({super.key});

  @override
  State<Files> createState() => _FilesState();
}

final _controller = SidebarXController(selectedIndex: 0, extended: true);
const canvasColor = Color(0xFFFFFFFF);
final _key = GlobalKey<ScaffoldState>();

int enterCounr = 0, exitCount = 0,countInput = 0, countOut = 0,inkTapPaint = 0, inkTapFile = 0, inkExitFile = 0;
int windowPressed=0, windowExit=0;
int taskBarFile=0, endTaskBaeFile= 0;


class _FilesState extends State<Files> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(

      child: Builder(builder: (context) {
        final isSmallScreen = MediaQuery.of(context).size.width<600 ;

        return Scaffold(

          backgroundColor: Colors.white,
            key: _key,
            appBar: isSmallScreen
                ? AppBar(
              backgroundColor: Color(0xFF374852),
                    title: Text('File Explorer', style: TextStyle(color: Colors.white),),
                    leading: IconButton(
                      onPressed: () {
                        _key.currentState?.openDrawer();
                      },
                      icon: Icon(Icons.menu, color: Colors.white54,),
                    ),
                  )
                :null,
            drawer: SideBarXExample(
              controller: _controller,
            ),
            body: Row(
              children: [
                if (!isSmallScreen) SideBarXExample(controller: _controller),
                Expanded(
                    child: Center(
                  child: AnimatedBuilder(
                    animation: _controller,
                    builder: (context, child) {
                      switch (_controller.selectedIndex) {
                        case 0:
                          _key.currentState?.closeDrawer(
                          );
                          return HomePage();
                        case 1:
                          _key.currentState?.closeDrawer();
                          return Center(
                            child: Text(
                              'Downloads',
                              style:
                                  TextStyle(color: Colors.grey, fontSize: 40),
                            ),
                          );
                        case 2:
                          _key.currentState?.closeDrawer();
                          return Center(
                            child: Text(
                              'Pictures',
                              style:
                                  TextStyle(color: Colors.grey, fontSize: 40),
                            ),
                          );
                        case 3:
                          _key.currentState?.closeDrawer();
                          return Center(
                            child: Text(
                              'Theme',
                              style:
                                  TextStyle(color: Colors.grey, fontSize: 40),
                            ),
                          );
                        default:
                          return Center(
                            child: Text(
                              'Home',
                              style:
                                  TextStyle(color: Colors.grey, fontSize: 40),
                            ),
                          );
                      }
                    },
                  ),
                ))
              ],
            ));
      }),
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
                title: Text('Refresh'),
                onTap: () {
                  setState(() {
                    inkTapPaint=0;
                    inkTapFile=0;
                    inkExitFile=0;
                  });
                  Navigator.pop(context);
                },
              ),
              ListTile(
                title: Text('Create Folder'),
                onTap: () {
                  Navigator.pop(context);
                },
              ),
              // ListTile(
              //   title: Text('Change Background'),
              //   onTap: () {
              //     Navigator.pop(context);
              //   },
              // ),
            ],
          );
        });
  }
}

class SideBarXExample extends StatelessWidget {
  const SideBarXExample({Key? key, required SidebarXController controller})
      : _controller = controller,
        super(key: key);
  final SidebarXController _controller;
  @override
  Widget build(BuildContext context) {
    return SidebarX(

      controller: _controller,
      theme: const SidebarXTheme(
        selectedIconTheme: IconThemeData(color: Color(0x7B2196F3)),
     hoverTextStyle: TextStyle(color: Color(0x7B2196F3)),
        decoration: BoxDecoration(
            color: canvasColor,
            borderRadius: BorderRadius.only(
                topRight: Radius.circular(0),
                bottomRight: Radius.circular(0))),
        iconTheme: IconThemeData(
          color: Colors.blueGrey,
        ),
        selectedTextStyle: TextStyle(color: Colors.black87),
      ),
      extendedTheme:  SidebarXTheme(
        iconTheme: IconThemeData(
          color: Colors.blueGrey
        ),
        textStyle: TextStyle(color: Colors.black54),
        selectedIconTheme: IconThemeData(color: Color(0x7B2196F3)) ,
          width: 250)
      ,
      footerDivider: Divider(color: Colors.grey[100], height: 1),
      headerBuilder: (context, extended) {
        return const SizedBox(
          height: 20,
          // child: Icon(
          //   Icons.account_circle_outlined,
          //   size: 60,
          //   color: Colors.blueGrey,
          // ),
        );
      },
      items: const [
        SidebarXItem(
          icon: Icons.desktop_mac_outlined,
          label: 'Desktop'
        ),
        SidebarXItem(icon: Icons.arrow_downward_sharp,
            label: 'Downloads'),
        SidebarXItem(icon: Icons.image, label: 'Pictures'),
        SidebarXItem(icon: Icons.dark_mode, label: 'Light/Dark Mode'),
      ],
    );
  }
}
