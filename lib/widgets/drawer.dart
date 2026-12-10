import 'package:flutter/material.dart';

class MyDrawer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final imageUrl =
        "https://www.google.com/search?sca_esv=eddda7d15192c919&sxsrf=AKL5yDi93A3MibG2iI_ChPzKdoE7lLsIWg:1796894935283&udm=2&fbs=ACAhTvwdifjn2dKXmjtOfBxVFl_koHVe5RLSnJlTH2QYaq_YVWJKALjCNlIJviHEZmQkH1sn-YIO7qUGKgahHUqK1rQelwoxrjCOCmffYj3jTNwSGdFTBA_3CkYU678h9IqiR8Tuc9_KkQV9_cfL6oFWcz3n1aVNoOamoZ871dT8OUgeoQIQVIBxaNfLBGo1_-MdtVla33FzNifytJICV5z7A05bzYnLjg&q=ronaldo+4k&sa=X&ved=2ahUKEwirtMOiw8iYAxX9amwGHeh7Fc8QtKgLegQIGBAB&biw=1528&bih=775&dpr=1.25#sv=CAMSUxoyKhBlLU8zRXhwS0dnVWluNFhNMg5PM0V4cEtHZ1VpbjRYTToOQ3hOYzJZOFZwYlI4YU0gBCoXCgFzEhBlLU8zRXhwS0dnVWluNFhNGAEwAVACGAcgqvvp9g5KCBACGAEgAigB";
    return Drawer(
      child: ListView(
        children: [
          DrawerHeader(
            padding: EdgeInsets.zero,
            child: UserAccountsDrawerHeader(
              margin: EdgeInsets.zero,
              accountName: Text("Cristiano Ronaldo"),
              accountEmail: Text("suii@gmail.com"),
              currentAccountPicture: CircleAvatar(
                backgroundImage: NetworkImage(imageUrl),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
