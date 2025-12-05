import 'package:flutter/material.dart';

class Topics extends StatelessWidget {
  const Topics({super.key, required this.title, required this.color, required this.icon, required this.onTap});

  final String title;
  final Color color;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 200,
        width: 200,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Stack(
          children: [
            Center(
              child: 
              Icon(
              icon,
              size: 70,
              color: Colors.white,
                          ),),
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                width: 200,
                height: 60,
                color: Color.fromARGB(255, 255, 254, 254),
                child: Center(
                  child: Text(
                    title,
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
