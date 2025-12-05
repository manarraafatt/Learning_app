import 'package:flutter/material.dart';
import 'package:learning_app/models/item_widget.dart';
import 'package:learning_app/models/items.dart';

class PhrasesPage extends StatelessWidget {
 PhrasesPage({super.key});

  final phrases = [
  Item(
    enName: "Hello",
    itName: "Ciao",
    color: Color(0XFFAAD28F),
    imagePath: "assets/images/phrases/Hello.png",
    imageColor: Colors.white,
    sound: "sounds/phrases/hello.mp3"
  ),
  Item(
    enName: "Good morning",
    itName: "Buongiorno",
    color: Color(0XFFAAD28F),
    imagePath: "assets/images/phrases/Good_morning.png",
    imageColor: Colors.white,
    sound: "sounds/phrases/good_morning.mp3"
  ),
  Item(
    enName: "How are you?",
    itName: "Come stai?",
    color: Color(0XFFAAD28F),
    imagePath: "assets/images/phrases/How_are_you.png",
    imageColor: Colors.white,
    sound: "sounds/phrases/how_are_you.mp3"
  ),
  Item(
    enName: "Thank you",
    itName: "Grazie",
    color: Color(0XFFAAD28F),
    imagePath: "assets/images/phrases/Thank_you.png",
    imageColor: Colors.white,
    sound: "sounds/phrases/thank_you.mp3"
  ),
  Item(
    enName: "Please",
    itName: "Per favore",
    color: Color(0XFFAAD28F),
    imagePath: "assets/images/phrases/Please.png",
    imageColor: Colors.white,
    sound: "sounds/phrases/please.mp3"
  ),
  Item(
    enName: "Excuse me",
    itName: "Mi scusi",
    color: Color(0XFFAAD28F),
    imagePath: "assets/images/phrases/Excuse_me.png",
    imageColor: Colors.white,
    sound: "sounds/phrases/excuse_me.mp3"
  ),
  Item(
    enName: "Yes",
    itName: "Sì",
    color: Color(0XFFAAD28F),
    imagePath: "assets/images/phrases/Yes.png",
    imageColor: Colors.white,
    sound: "sounds/phrases/yes.mp3"
  ),
  Item(
    enName: "No",
    itName: "No",
    color: Color(0XFFAAD28F),
    imagePath: "assets/images/phrases/No.png",
    imageColor: Colors.white,
    sound: "sounds/phrases/no.mp3"
  ),
  Item(
    enName: "Good night",
    itName: "Buonanotte",
    color: Color(0XFFAAD28F),
    imagePath: "assets/images/phrases/Good_night.png",
    imageColor: Colors.white,
    sound: "sounds/phrases/good_night.mp3"
  ),
  Item(
    enName: "I’m sorry",
    itName: "Mi dispiace",
    color: Color(0XFFAAD28F),
    imagePath: "images/phrases/Im_sorry.png",
    imageColor: Colors.white,
    sound: "sounds/phrases/i'm_sorry.mp3"
  ),
  Item(
    enName: "Goodbye",
    itName: "Arrivederci",
    color: Color(0XFFAAD28F),
    imagePath: "assets/images/phrases/Goodbye.png",
    imageColor: Colors.white,
    sound: "sounds/phrases/goodbye.mp3"
  ),
];



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 255, 254, 254),
      appBar: AppBar(
        backgroundColor: Color(0XFFAAD28F),
        title: Text("Phrases",style: TextStyle(
          color: Colors.white,
          fontSize: 24
        ),),
      ),
      body: ListView.builder(
        itemCount: phrases.length,
        itemBuilder: (context, index) {
          return ItemWidget(item: phrases[index]);
        },
      ),
    );
  }
}