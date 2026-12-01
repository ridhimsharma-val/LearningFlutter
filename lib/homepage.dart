import 'package:flutter/material.dart';


class Homepage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    String name = "CR7";
    return  Scaffold(
        body: Center (
            child: Text("suiii by $name")),
      );
  }
}