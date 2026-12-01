import 'package:flutter/material.dart';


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
     drawer: Drawer(),
      );
  }
}