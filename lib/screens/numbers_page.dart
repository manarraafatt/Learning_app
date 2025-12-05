import 'package:flutter/material.dart';
import 'package:learning_app/models/item_widget.dart';
import 'package:learning_app/models/items.dart';

class NumbersPage extends StatelessWidget {
   NumbersPage({super.key});

  final numbers = [
  Item(
    enName: "One",
    itName: "Uno",
    imagePath: "images/numbers/one.png",
    color: Color(0XFF8EB9DF),
    imageColor: Color(0XFFEFF5F9),
    sound: "",
  ),
  Item(
    enName: "Two",
    itName: "Due",
    imagePath: "images/numbers/two.png",
    color: Color(0XFF8EB9DF),
    imageColor: Color(0XFFEFF5F9),
    sound: "",
  ),
  Item(
    enName: "Three",
    itName: "Tre",
    imagePath: "images/numbers/three.png",
    color: Color(0XFF8EB9DF),
    imageColor: Color(0XFFEFF5F9),
    sound: "",
  ),
  Item(
    enName: "Four",
    itName: "Quattro",
    imagePath: "images/numbers/four.png",
    color: Color(0XFF8EB9DF),
    imageColor: Color(0XFFEFF5F9),
    sound: "",
  ),
  Item(
    enName: "Five",
    itName: "Cinque",
    imagePath: "images/numbers/five.png",
    color: Color(0XFF8EB9DF),
    imageColor: Color(0XFFEFF5F9),
    sound: "",
  ),
  Item(
    enName: "Six",
    itName: "Sei",
    imagePath: "images/numbers/six.png",
    color: Color(0XFF8EB9DF),
    imageColor: Color(0XFFEFF5F9),
    sound: "",
  ),
  Item(
    enName: "Seven",
    itName: "Sette",
    imagePath: "images/numbers/seven.png",
    color: Color(0XFF8EB9DF),
    imageColor: Color(0XFFEFF5F9),
    sound: "",
  ),
  Item(
    enName: "Eight",
    itName: "Otto",
    imagePath: "images/numbers/eight.png",
    color: Color(0XFF8EB9DF),
    imageColor: Color(0XFFEFF5F9),
    sound: "",
  ),
  Item(
    enName: "Nine",
    itName: "Nove",
    imagePath: "images/numbers/nine.png",
    color: Color(0XFF8EB9DF),
    imageColor: Color(0XFFEFF5F9),
    sound: "",
  ),
  Item(
    enName: "Ten",
    itName: "Dieci",
    imagePath: "images/numbers/ten.png",
    color: Color(0XFF8EB9DF),
    imageColor: Color(0XFFEFF5F9),
    sound: "",
  ),
];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 254, 254),
      appBar: AppBar(
        backgroundColor: const Color(0XFF8EB9DF),
        title: const Text(
          "Numbers",
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
          ),
        ),
      ),
      body: ListView.builder(
        itemCount: numbers.length,
        itemBuilder: (context, index) {
          return ItemWidget(
            item: numbers[index],
          );
        },
      ),
    );
  }
}
