import 'package:flutter/material.dart';
import 'package:learning_app/models/items.dart';
import 'package:audioplayers/audioplayers.dart';

class ItemWidget extends StatelessWidget {
  ItemWidget({super.key, required this.item});

  final Item item;
  final player = AudioPlayer();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Container(
              margin: const EdgeInsets.only(top: 50),
              padding: const EdgeInsets.only(left: 20, right: 20, top: 40, bottom: 20),
              decoration: BoxDecoration(
                color: item.color,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.enName,
                        style: const TextStyle(
                          fontSize: 22,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        item.itName,
                        style: const TextStyle(
                          fontSize: 18,
                          color: Colors.white70,
                        ),
                      ),
                    ],
                  ),
            
                  const Spacer(),
            
                  IconButton(
                    onPressed: () async{
                        await player.setSource(AssetSource(item.sound));
                        await player.resume();
                    },
                    icon: const Icon(Icons.play_arrow, color: Colors.white, size: 30),
                  ),
                ],
              ),
            ),
          ),

          Positioned(
            top: -10,
            left: 20,
            child: CircleAvatar(
              radius: 45,
              backgroundColor: Colors.white,
              child: CircleAvatar(
                radius: 40,
                backgroundColor: item.imageColor,
                backgroundImage: AssetImage(item.imagePath),
              ),
            ),
          ),
        ],
      ),
    );
  }
}