import 'package:flutter/material.dart';
import 'package:my_app/widgets/themes.dart';
import 'package:velocity_x/velocity_x.dart';

class CatalogHeader extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        "Catalog App".text.xl5.bold
            .color(MyThemes.bluishColor)
            .make(), //similar to Text("Catalog App")
        "Trending Products".text.xl2.make(),
      ],
    );
  }
}
