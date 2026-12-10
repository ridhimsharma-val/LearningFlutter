import 'package:flutter/material.dart';
import 'package:my_app/widgets/drawer.dart';


class Homepage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    String name = "CR7";
    return  Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pink,
        title: Center(
          child: Text("GOAT")) ,
      ),
        body: Center (
            child: Text("suiii by $name")),
     drawer: MyDrawer(),
      );
  }
}