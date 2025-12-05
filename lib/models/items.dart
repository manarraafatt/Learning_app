import 'package:flutter/material.dart';

class Item {
  final String enName;
  final String itName;
  final String imagePath;
  final Color color;
  final Color imageColor;
  final String sound;


  Item({
    required this.enName,
    required this.itName,
    required this.color,
    required this.imagePath,
    required this.imageColor,
    required this.sound
  });
}
