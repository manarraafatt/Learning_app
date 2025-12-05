import 'package:flutter/material.dart';
import 'package:learning_app/models/item_widget.dart';
import 'package:learning_app/models/items.dart';

class ColorsPage extends StatelessWidget {
   ColorsPage({super.key});

  final colors = [
  Item(
    enName: "Black",
    itName: "Nero",
    imagePath: "images/colors/color_black.png",
    color: Color(0XFFF8D374),
    imageColor: Color(0XFFFFF3D9),
    sound: "sounds/colors/black.mp3",
  ),
  Item(
    enName: "Brown",
    itName: "Marrone",
    imagePath: "images/colors/color_brown.png",
    color: Color(0XFFF8D374),
    imageColor: Color(0XFFFFF3D9),
    sound: "sounds/colors/brown.mp3",
  ),
  Item(
    enName: "Dusty Yellow",
    itName: "Giallo Polveroso",
    imagePath: "images/colors/color_dusty_yellow.png",
    color: Color(0XFFF8D374),
    imageColor: Color(0XFFFFF3D9),
    sound: "sounds/colors/dusty_yellow.mp3",
  ),
  Item(
    enName: "Gray",
    itName: "Grigio",
    imagePath: "images/colors/color_gray.png",
    color: Color(0XFFF8D374),
    imageColor: Color(0XFFFFF3D9),
    sound: "sounds/colors/gray.mp3",
  ),
  Item(
    enName: "Green",
    itName: "Verde",
    imagePath: "images/colors/color_green.png",
    color: Color(0XFFF8D374),
    imageColor: Color(0XFFFFF3D9),
    sound: "sounds/olors/green.mp3",
  ),
  Item(
    enName: "Red",
    itName: "Rosso",
    imagePath: "images/colors/color_red.png",
    color: Color(0XFFF8D374),
    imageColor: Color(0XFFFFF3D9),
    sound: "sounds/colors/red.mp3",
  ),
  Item(
    enName: "White",
    itName: "Bianco",
    imagePath: "images/colors/color_white.png",
    color: Color(0XFFF8D374),
    imageColor: Color(0XFFFFF3D9),
    sound: "sounds/colors/white.mp3",
  ),
  Item(
    enName: "Yellow",
    itName: "Giallo",
    imagePath: "images/colors/yellow.png",
    color: Color(0XFFF8D374),
    imageColor: Color(0XFFFFF3D9),
    sound: "sounds/colors/yellow.mp3",
  ),
];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 255, 254, 254),
      appBar: AppBar(
        backgroundColor: Color(0XFFF8D374),
        title: Text("Colors",style: TextStyle(
          color: Colors.white,
          fontSize: 24
        ),),
      ),
      body: ListView.builder(
        itemCount: colors.length,
        itemBuilder: (context, index) {
          return ItemWidget(item: colors[index]);
        },
      ),
    );
  }
}