import 'package:flutter/material.dart';

class MyDrawer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final imageUrl = "https://in.pinterest.com/pin/680747299964119098/";
    return Drawer(
      child: ListView(
        children: [
          DrawerHeader(
            padding: EdgeInsets.zero,
            child: UserAccountsDrawerHeader(
              margin: EdgeInsets.zero,
              accountName: Text("Cristiano Ronaldo"),
              accountEmail: Text("suii@gmail.com"),
              currentAccountPicture: Image.network(imageUrl),
            ),
          ),
        ],
      ),
    );
  }
}
