import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:my_app/models/catalogue.dart';
import 'package:my_app/pages/home_widgets/catalog_header.dart';
import 'package:my_app/pages/home_widgets/catalog_list.dart';
import 'package:my_app/widgets/drawer.dart';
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
    return Scaffold(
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





