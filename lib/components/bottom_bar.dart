import 'package:flutter/material.dart';
import 'package:learning_app/screens/home_page.dart';
import 'package:learning_app/screens/profile_page.dart';

class BottomBar extends StatelessWidget {
  const BottomBar({super.key, this.currentIndex = 0});

  final int currentIndex;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(15),
      child: Container(
        height: 70,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 8,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            IconButton(
              onPressed: () {
                if (currentIndex != 0) {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => Homepage()),
                  );
                }
              },
              icon: Icon(
                Icons.home,
                size: 30,
                color: currentIndex == 0 ? Colors.blue : Colors.grey[500],
              ),
            ),


            // 👤 الـ Profile
            IconButton(
              onPressed: () {
                if (currentIndex != 1) {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => ProfilePage()),
                  );
                }
              },
              icon: Icon(
                Icons.person,
                size: 30,
                color: currentIndex == 1 ? Colors.blue : Colors.grey[500],
              ),
            ),
          ],
        ),
      ),
    );
  }
}