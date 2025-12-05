import 'package:flutter/material.dart';
import 'package:learning_app/models/item_widget.dart';
import 'package:learning_app/models/items.dart';

class FamilyPage extends StatelessWidget {
  FamilyPage({super.key});

  final familyMembers = [
    Item(
      enName: "Father",
      itName: "Padre",
      imagePath: "assets/images/family_members/family_father.png",
      color: Color(0XFFC3BBDE),
      imageColor: Color(0XFFE8E2EB),
      sound: "sounds/family_members/father.mp3"
    ),
    Item(
      enName: "Mother",
      itName: "Madre",
      imagePath: "assets/images/family_members/family_mother.png",
      color: Color(0XFFC3BBDE),
      imageColor: Color(0XFFE8E2EB),
      sound: "sounds/family_members/mother.mp3"
    ),
    Item(
      enName: "Grandfather",
      itName: "Nonno",
      imagePath: "assets/images/family_members/family_grandfather.png",
      color: Color(0XFFC3BBDE),
      imageColor: Color(0XFFE8E2EB),
      sound: "sounds/family_members/grandfather.mp3"
    ),
    Item(
      enName: "Grandmother",
      itName: "Nonna",
      imagePath: "assets/images/family_members/family_grandmother.png",
      color: Color(0XFFC3BBDE),
      imageColor: Color(0XFFE8E2EB),
      sound: "sounds/family_members/grandmother.mp3"
    ),
    Item(
      enName: "Older Brother",
      itName: "Fratello Maggiore",
      imagePath: "assets/images/family_members/family_older_brother.png",
      color: Color(0XFFC3BBDE),
      imageColor: Color(0XFFE8E2EB),
      sound: "sounds/family_members/older_brother.mp3"
    ),
    Item(
      enName: "Older Sister",
      itName: "Sorella Maggiore",
      imagePath: "assets/images/family_members/family_older_sister.png",
      color: Color(0XFFC3BBDE),
      imageColor: Color(0XFFE8E2EB),
      sound: "sounds/family_members/older_sister.mp3"
    ),
    Item(
      enName: "Younger Brother",
      itName: "Fratello Minore",
      imagePath: "assets/images/family_members/family_younger_brother.png",
      color: Color(0XFFC3BBDE),
      sound: "sounds/family_members/younger_brother.mp3",
      imageColor: Color(0XFFE8E2EB),
    ),
    Item(
      enName: "Younger Sister",
      itName: "Sorella Minore",
      imagePath: "assets/images/family_members/family_younger_sister.png",
      color: Color(0XFFC3BBDE),
      imageColor: Color(0XFFE8E2EB),
      sound: "sounds/family_members/younger_sister.mp3"
    ),
    Item(
      enName: "Son",
      itName: "Figlio",
      imagePath: "assets/images/family_members/family_son.png",
      color: Color(0XFFC3BBDE),
      imageColor: Color(0XFFE8E2EB),
      sound: "sounds/family_members/son.mp3"
    ),
    Item(
      enName: "Daughter",
      itName: "Figlia",
      imagePath: "images/family_members/family_daughter.png",
      color: Color(0XFFC3BBDE),
      imageColor: Color(0XFFE8E2EB),
      sound: "sounds/family_members/daughter.mp3"
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 255, 254, 254),
      appBar: AppBar(
        backgroundColor: Color(0XFFC3BBDE),
        title: Text(
          "Family Members",
          style: TextStyle(color: Colors.white, fontSize: 24),
        ),
      ),
      body: ListView.builder(
        itemCount: familyMembers.length,
        itemBuilder: (context, index) {
          return ItemWidget(item: familyMembers[index]);
        },
      ),
    );
  }
}
