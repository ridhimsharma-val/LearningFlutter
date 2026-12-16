import 'package:flutter/material.dart';
import 'package:my_app/models/catalogue.dart';
import 'package:my_app/widgets/themes.dart';
import 'package:velocity_x/velocity_x.dart';

class HomeDetailPage extends StatelessWidget {
  final Item catalog;

  const HomeDetailPage({super.key, required this.catalog});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyThemes.creamColor,
      appBar: AppBar(),
      body: SafeArea(
        child: Column(
          children: [
            Hero(
              tag: Key(catalog.id.toString()),
              child: SizedBox(
                height: 400,
                width: double.infinity,
                child: Image.network(catalog.image, fit: BoxFit.contain).p16(),
              ),
            ),
            Expanded(
              child: VxArc(
                height: 30.0,
                arcType: VxArcType.convey,
                edge: VxEdge.top,
                child: Container(color: Colors.red),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
