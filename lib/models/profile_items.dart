import 'package:flutter/material.dart';

class ProfileItems extends StatelessWidget {
  const ProfileItems({super.key, required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
              padding: const EdgeInsets.all(20.0),
              child: Row(
                children: [
                  Icon(icon, size: 32),
                  SizedBox(width: 15),
                  Text(
                    text,
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            );
  }
}
 