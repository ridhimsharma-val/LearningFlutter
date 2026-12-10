import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class MyDrawer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final imageUrl =
        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSE5a5GOP1iJKmwzbd7_D110mxiJgzzCgGAxefrg5Kulg&s=10";
    return Drawer(
      child: ListView(
        children: [
          DrawerHeader(
            padding: EdgeInsets.zero,
            child: UserAccountsDrawerHeader(
              margin: EdgeInsets.zero,
              decoration: BoxDecoration(color: Colors.pink),
              accountName: Text("Cristiano Ronaldo"),
              accountEmail: Text("suii@gmail.com"),
              currentAccountPicture: CircleAvatar(
                backgroundImage: NetworkImage(imageUrl),
              ),
            ),
          ),

          ListTile(
            leading: Icon(CupertinoIcons.home),
            title: Text("Home", textScaleFactor: 1.2),
          ),
          ListTile(
            leading: Icon(CupertinoIcons.group),
            title: Text("Clubs", textScaleFactor: 1.2),
          ),
          ListTile(
            leading: Icon(CupertinoIcons.chart_bar),
            title: Text("Records", textScaleFactor: 1.2),
          ),
          ListTile(
            leading: Icon(CupertinoIcons.speaker),
            title: Text("Larp", textScaleFactor: 1.2),
          ),
        ],
      ),
    );
  }
}
