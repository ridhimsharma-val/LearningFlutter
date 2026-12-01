import 'package:flutter/material.dart';


class Homepage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    String name = "CR7";
    return  Material(
        child: Center (
            child: Text("suiii by $name")),
      );
  }
}