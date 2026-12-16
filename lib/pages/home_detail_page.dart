import 'package:flutter/material.dart';
import 'package:my_app/models/catalogue.dart';
import 'package:velocity_x/velocity_x.dart';

class HomeDetailPage extends StatelessWidget {
  final Item catalog;

  const HomeDetailPage({super.key, required this.catalog});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(children: [
          Image.network(catalog.image)
        ]).p16(),
      ));
  }
}
