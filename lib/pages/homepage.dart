import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:my_app/models/catalogue.dart';
import 'package:my_app/widgets/drawer.dart';
import 'package:my_app/widgets/item_widget.dart';
import 'package:my_app/widgets/themes.dart';

import 'dart:convert';

import 'package:velocity_x/velocity_x.dart';

class Homepage extends StatefulWidget {
  const new({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  @override
  void initState() {
    super.initState();
    loadData();
  }

  loadData() async {
    await Future.delayed(Duration(seconds: 2));
    var catalogjson = await rootBundle.loadString(
      "assets/files/catalogue_data.json",
    );
    var decodedData = jsonDecode(catalogjson);
    var productsData = decodedData;
    CatalogModel.items =
        List.from(productsData) // catalog mode which already contains a list we putted the list we get fromproducts data in it and mapped it with oour mapping given and at last converted it to list also
            .map<Item>(
              (item) => Item.fromMap(item),
            ) // converted product that we getting to item object
            .toList(); //converted result back to list
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    //final dummyList = List.generate(10, (index) => CatalogModel.items[0]);
    return Scaffold(
      // appBar: AppBar(title: Center(child: Text("GOAT"))),
      // body: Padding(
      //   padding: const EdgeInsets.all(16.0),
      //   child: (CatalogModel.items.isNotEmpty)
      //       // ? ListView.builder(
      //       //     itemCount: CatalogModel.items.length,
      //       //     itemBuilder: (context, index) {
      //       //       return ItemWidget(item: CatalogModel.items[index]);
      //       //     },
      //       //   )

      //       ? GridView.builder(
      //           gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
      //             crossAxisCount: 2,
      //             mainAxisSpacing: 16,
      //             crossAxisSpacing: 16,
      //           ), //number of items in 1 row
      //           itemBuilder: (context, index) {
      //             final item = CatalogModel.items[index];
      //             return Card(
      //               clipBehavior: Clip.antiAlias,
      //               shape: RoundedRectangleBorder(
      //                 borderRadius: BorderRadius.circular(10),
      //               ),
      //               child: GridTile(
      //                 header: Container(
      //                   decoration: BoxDecoration(color: Colors.pink),
      //                   padding: const EdgeInsets.all(12), // compiler kopata chljaega that it will not be changed so no rebeuildin type shii
      //                   child: Text(
      //                     item.name,
      //                     style: TextStyle(color: Colors.white),
      //                   ),
      //                 ),
      //                 footer: Container(
      //                   decoration: BoxDecoration(color: Colors.black),
      //                   padding: const EdgeInsets.all(12),
      //                   child: Text(
      //                     item.price.toString(),
      //                     style: TextStyle(color: Colors.white),
      //                   ),
      //                 ),
      //                 child: Image.network(item.image),
      //               ),
      //             );
      //           },
      //           itemCount: CatalogModel.items.length,
      //         )
      //       : Center(
      //           child: CircularProgressIndicator(),
      //         ), // if empty then do this
      // ),
      // drawer: MyDrawer(),
      backgroundColor: MyThemes.creamColor,
      body: SafeArea(
        child: Container(
          // will use velocity x dependency to code
          padding: Vx.m32, // similar to edge insets
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CatalogHeader(),
              if (CatalogModel.items.isNotEmpty)
                CatalogList().expand()
              else
                CircularProgressIndicator().centered().expand(),    //expanded to make it in center
            ],
          ),
        ),
      ),
    );
  }
}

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

class CatalogList extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      itemCount: CatalogModel.items.length,
      itemBuilder: (context, index) {
        final catalog = CatalogModel.items[index];
        return CatalogItem(catalog: catalog);
      },
    );
  }
}

class CatalogItem extends StatelessWidget {
  final Item catalog;

  const CatalogItem({super.key, required this.catalog});

  @override
  Widget build(BuildContext context) {
    return VxBox(
      child: Row(
        children: [
          CatalogImage(image: catalog.image),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                catalog.name.text.lg.color(MyThemes.bluishColor).bold.make(),
                catalog.desc.text.textStyle(context.captionStyle).make(),
                10.heightBox,
                ButtonBar(
                  alignment: MainAxisAlignment.spaceBetween,
                  buttonPadding: EdgeInsets.zero,   // didnt wanted the padding that was coming due to the alignment
                  children: [
                    "\$${catalog.price}".text.bold.xl.make(),
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.pink,
                      ),
                      child: "Buy".text.color(Colors.white).make(),
                    ),
                  ],
                ).pOnly(right: 8.0),
              ],
            ),
          ),
        ],
      ),
    ).white.square(150).roundedLg.make().py(16); //p:padding, y:vertical
  }
}

class CatalogImage extends StatelessWidget {
  final String image;

  const CatalogImage({super.key, required this.image});

  @override
  Widget build(BuildContext context) {
    return Image.network(image).box.p8.rounded
        .color(MyThemes.creamColor)
        .make()
        .w(200)
        .p16(); //outside padding
  }
}
